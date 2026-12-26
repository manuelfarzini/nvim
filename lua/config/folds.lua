vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldmethod = "expr"
vim.o.foldexpr = vim.treesitter.foldexpr
vim.opt.fillchars:append({ fold = " " })

local api, fn, ts = vim.api, vim.fn, vim.treesitter
local manu = { c = true, cpp = true, java = true, javascript = true, typescript = true, tsx = true }

local function getline(buf, row)
  return api.nvim_buf_get_lines(buf, row, row + 1, false)[1] or ""
end

ts.query.add_predicate("manu-multiline?", function(match, _, _, predicate)
  local nodes = match[predicate[2]]
  local last, col = nodes[#nodes]:end_()
  return last - (col == 0 and 1 or 0) > nodes[1]:start()
end)

local function fold_range(first, after_last)
  -- Single-line ranges can split an enclosing native fold when foldminlines is zero.
  return { range = { first, 0, after_last > first + 1 and after_last or first, 0 } }
end

ts.query.add_directive("manu-fold-body!", function(match, _, buf, predicate, metadata)
  local id = predicate[2]
  local body = match[id][1]
  local first, col, last, end_col = body:range()
  local prefix = getline(buf, first):sub(1, col):gsub("%s+$", "")
  while prefix == "" and first > 0 do
    first = first - 1
    prefix = getline(buf, first):gsub("%s+$", "")
  end
  -- The next catch header can share the closing brace's line.
  if getline(buf, last):sub(end_col + 1):match("^%s*catch%s*%(") then end_col = 0 end
  metadata[id] = fold_range(first, last + (end_col > 0 and 1 or 0))
  metadata.signature_col = #prefix
end)

local function line_comment(node, row, buf)
  if not node or not node:type():find("comment") then return false end
  local start, col = node:start()
  return start == row and getline(buf, row):sub(col + 1, col + 2) == "//"
end

ts.query.add_directive("manu-fold-comment!", function(match, _, buf, predicate, metadata)
  local id = predicate[2]
  local node = match[id][1]
  local first = node:start()
  if node:end_() ~= first then return end
  local last = first
  if line_comment(node, first, buf) and not line_comment(node:prev_named_sibling(), first - 1, buf) then
    local next_node = node:next_named_sibling()
    while line_comment(next_node, last + 1, buf) do
      last, next_node = last + 1, next_node:next_named_sibling()
    end
  end
  metadata[id] = fold_range(first, last + 1)
end)

local function visit_folds(buf, parser, start_row, end_row, visit)
  local tree = parser and parser:trees()[1]
  local query = tree and ts.query.get(parser:lang(), "folds")
  if not query then return end
  local id = fn.index(query.captures, "fold") + 1
  for _, match, metadata in query:iter_matches(tree:root(), buf, start_row, end_row) do
    local nodes = match[id]
    if nodes then
      local start = ts.get_range(nodes[1], buf, metadata[id])
      local stop = #nodes == 1 and start or ts.get_range(nodes[#nodes], buf, metadata[id])
      local result = visit(start[1] + 1, stop[4] + (stop[5] > 0 and 1 or 0), nodes[1], metadata)
      if result ~= nil then return result end
    end
  end
end

local function comment_preview(buf, row, last, text)
  if not text:match("^/%*+[!<]*%s*$") then return text end
  for r = row + 1, last - 1 do
    local part = vim.trim(getline(buf, r))
    if part:match("^%*+/$") then break end
    part = vim.trim(part:gsub("^%*+", ""):gsub("%s*%*+/$", ""))
    if part ~= "" then
      return text:gsub("%s+$", "") .. " " .. part
    end
  end
  return text
end

local fold_icon = " " .. fn.nr2char(0xf42d)
local function default_foldtext()
  return { { fn.getline(vim.v.foldstart) }, { fold_icon, "Comment" } }
end
vim.o.foldtext = default_foldtext

-- Draw only the suffix over Neovim's original, fully highlighted signature.
local ns = api.nvim_create_namespace("manu_fold")
local function fold_end_at(line)
  if fn.foldclosed(line) == line then return fn.foldclosedend(line) end
end

api.nvim_set_decoration_provider(ns, {
  on_win = function(_, win, buf)
    local options = vim.wo[win]
    return options.foldenable and options.foldtext == "" and manu[ts.language.get_lang(vim.bo[buf].filetype)] == true
  end,
  on_range = function(_, win, buf, row)
    local last
    if win == api.nvim_get_current_win() then
      last = fold_end_at(row + 1)
    else
      last = api.nvim_win_call(win, function() return fold_end_at(row + 1) end)
    end
    if not last then return end
    local parser = ts.get_parser(buf, nil, { error = false })
    local col = visit_folds(buf, parser, last - 1, last, function(first, stop, _, metadata)
      if first == row + 1 and stop == last then return metadata.signature_col end
    end)
    local line, text = getline(buf, row), fold_icon
    if not col then
      col = #line
      if line:match("^%s*/[*/]") then
        col = #line:match("^%s*")
        text = comment_preview(buf, row, last, line:sub(col + 1)):gsub("%s+$", "") .. fold_icon
      end
    end
    local left = fn.strdisplaywidth(line:sub(1, col))
    local pad = math.max(0, fn.strdisplaywidth(line) - left - fn.strdisplaywidth(text, left))
    api.nvim_buf_set_extmark(buf, ns, row, col, {
      ephemeral = true, virt_text_pos = "overlay", virt_text = { { text .. string.rep(" ", pad), "Comment" } },
    })
  end,
})

local function enable_cpp_folds(buf)
  if not api.nvim_buf_is_loaded(buf) or not vim.b[buf].cpp_folds_pending then return end
  vim.b[buf].cpp_folds_pending = nil
  if vim.bo[buf].filetype ~= "cpp" then return end
  for _, win in ipairs(fn.win_findbuf(buf)) do
    if vim.wo[win].foldexpr == "0" then vim.wo[win][0].foldexpr = ts.foldexpr end
  end
end

api.nvim_create_autocmd({ "LspAttach", "LspDetach", "BufWinEnter", "FileType" }, {
  callback = function(ev)
    local buf = ev.buf
    if vim.bo[buf].buftype ~= "" then return end
    local expr = ts.foldexpr
    local lang = ts.language.get_lang(vim.bo[buf].filetype)
    local styled = manu[lang]
    if vim.bo[buf].filetype == "cpp" then
      -- Attaching foldexpr before the first tree makes its change callback scan the file twice.
      if ev.event == "FileType" then
        local parser = ts.get_parser(buf, nil, { error = false })
        if parser and not parser:trees()[1] then
          vim.b[buf].cpp_folds_pending = true
          parser:parse(false, vim.schedule_wrap(function() enable_cpp_folds(buf) end))
        end
      end
      if vim.b[buf].cpp_folds_pending then expr = "0" end
    elseif not styled then
      for _, client in ipairs(vim.lsp.get_clients({ bufnr = buf, method = "textDocument/foldingRange" })) do
        if ev.event ~= "LspDetach" or client.id ~= ev.data.client_id then
          expr = vim.lsp.foldexpr
          break
        end
      end
    end
    for _, win in ipairs(fn.win_findbuf(buf)) do
      local text = styled and "" or default_foldtext
      if vim.wo[win].foldtext ~= text then vim.wo[win][0].foldtext = text end
      if vim.wo[win].foldexpr ~= expr then vim.wo[win][0].foldexpr = expr end
    end
  end,
})

-- LSP has no function kind. Match syntax nodes to actual fold starts.
local functions = {
  function_definition = true, function_declaration = true, function_item = true,
  method_definition = true, method_declaration = true, constructor_declaration = true,
  arrow_function = true, lambda_expression = true, func_literal = true, preproc_function_def = true,
}

local function close_nested(first, last)
  vim.cmd(("%d,%dfoldclose!"):format(first, last))
  -- The recursive command also closes enclosing folds, such as a class or template.
  for _ = 1, fn.foldlevel(first) do
    local start, stop = fn.foldclosed(first), fn.foldclosedend(first)
    if start < 0 or start == first and stop == last then break end
    vim.cmd(first .. "foldopen")
  end
end

local function close_fold(first, last, recursive)
  local start, stop = fn.foldclosed(first), fn.foldclosedend(first)
  local attempts = 0
  for _ = 1, fn.foldlevel(first) do
    if start == first and stop == last or start > 0 and (start < first or stop > last) then break end
    vim.cmd(first .. "foldclose")
    local next_start, next_stop = fn.foldclosed(first), fn.foldclosedend(first)
    if start == next_start and stop == next_stop then break end
    start, stop, attempts = next_start, next_stop, attempts + 1
  end
  if start == first and stop == last then
    if recursive then close_nested(first, last) end
  else
    for _ = 1, attempts do vim.cmd(first .. "foldopen") end
  end
end

local function manu_fold(kind)
  if vim.b.cpp_folds_pending then enable_cpp_folds(api.nvim_get_current_buf()) end
  local expr = vim.wo.foldexpr
  if expr ~= vim.lsp.foldexpr and expr ~= ts.foldexpr then return end
  if kind == "comment" and expr == vim.lsp.foldexpr then
    vim.cmd("normal! zR")
    vim.lsp.foldclose("comment")
    return
  end

  local parser = ts.get_parser(0, nil, { error = false })
  if not parser or not ts.query.get(parser:lang(), "folds") then return end
  parser:parse()
  local styled = manu[parser:lang()]
  vim.cmd("normal! zR")
  local ranges = {}
  visit_folds(0, parser, nil, nil, function(first, last, node, metadata)
    local comment = kind == "comment" and node:type():find("comment")
    if styled then
      if first < last and (comment or kind == "function" and metadata.signature_col) then
        ranges[#ranges + 1] = { first, last }
      end
    elseif comment or kind == "function" and functions[node:type()] then
      local body = node:field("body")[1]
      if body and expr(first):sub(1, 1) ~= ">" then first = body:start() + 1 end
      if expr(first):sub(1, 1) ~= ">" then return end
      if body and expr(last):sub(1, 1) == "<" and fn.foldlevel(last) < fn.foldlevel(first) then first = last end
      ranges[#ranges + 1] = { first }
    end
  end)
  table.sort(ranges, function(a, b)
    if a[1] == b[1] then return (a[2] or 0) < (b[2] or 0) end
    return a[1] > b[1]
  end)
  if styled and ranges[1] and fn.foldlevel(ranges[1][1]) == 0 then vim.cmd("normal! zXzR") end
  local recursive = kind == "function"
  local previous
  for _, range in ipairs(ranges) do
    local first, last = unpack(range)
    if last then
      close_fold(first, last, recursive)
    elseif first ~= previous then
      vim.cmd(first .. "foldclose")
      local start = fn.foldclosed(first)
      if recursive and start > 0 then close_nested(start, fn.foldclosedend(first)) end
    end
    previous = first
  end
end

vim.keymap.set("n", "zf", function() manu_fold("function") end, { desc = "Fold only functions" })
vim.keymap.set("n", "zs", function() manu_fold("comment") end, { desc = "Fold only comments" })
