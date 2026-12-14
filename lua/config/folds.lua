vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldmethod = "expr"
vim.o.foldexpr = vim.treesitter.foldexpr
vim.opt.fillchars:append({ fold = " " })
vim.o.foldtext = function() return vim.fn.getline(vim.v.foldstart) .. " ⋯ " end

vim.api.nvim_create_autocmd({ "LspAttach", "LspDetach", "BufWinEnter" }, {
  callback = function(ev)
    if vim.bo[ev.buf].buftype ~= "" then return end
    local expr = vim.treesitter.foldexpr
    for _, client in ipairs(vim.lsp.get_clients({ bufnr = ev.buf, method = "textDocument/foldingRange" })) do
      if ev.event ~= "LspDetach" or client.id ~= ev.data.client_id then
        expr = vim.lsp.foldexpr
        break
      end
    end
    for _, win in ipairs(vim.fn.win_findbuf(ev.buf)) do
      if vim.wo[win].foldexpr ~= expr then vim.wo[win][0].foldexpr = expr end
    end
  end,
})

vim.keymap.set("n", "[[", "zk", { silent = true })
vim.keymap.set("n", "]]", "zj", { silent = true })

-- LSP has no function kind. Match syntax nodes to actual fold starts.
local functions = {
  function_definition = true, function_declaration = true, function_item = true,
  method_definition = true, method_declaration = true, constructor_declaration = true,
  arrow_function = true, lambda_expression = true, func_literal = true, preproc_function_def = true,
}

local function fold_only(kind)
  local expr = vim.wo.foldexpr
  if expr ~= vim.lsp.foldexpr and expr ~= vim.treesitter.foldexpr then return end
  if kind == "comment" and expr == vim.lsp.foldexpr then
    vim.cmd("normal! zR")
    vim.lsp.foldclose("comment")
    return
  end

  local parser = vim.treesitter.get_parser(0, nil, { error = false })
  local query = parser and vim.treesitter.query.get(parser:lang(), "folds")
  if not query then return end

  local rows = {}
  for id, node in query:iter_captures(parser:parse()[1]:root(), 0) do
    local match = kind == "function" and functions[node:type()]
      or kind == "comment" and node:type():find("comment")
    if query.captures[id] == "fold" and match then
      local line, last = node:start() + 1, node:end_() + 1
      local body = node:field("body")[1]
      if body and expr(line):sub(1, 1) ~= ">" then line = body:start() + 1 end
      if expr(line):sub(1, 1) == ">" then
        -- When parameters start a nested fold, close from the end of the body.
        if body and expr(last):sub(1, 1) == "<" and vim.fn.foldlevel(last) < vim.fn.foldlevel(line) then
          line = last
        end
        rows[line] = true
      end
    end
  end
  vim.cmd("normal! zR")
  local lines = vim.tbl_keys(rows)
  table.sort(lines)
  for i = #lines, 1, -1 do vim.cmd(lines[i] .. "foldclose") end
end

vim.keymap.set("n", "zf", function() fold_only("function") end, { desc = "Fold only functions" })
vim.keymap.set("n", "zs", function() fold_only("comment") end, { desc = "Fold only comments" })
