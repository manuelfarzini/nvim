-- stylua: ignore start

-- mojo
vim.filetype.add({
  extension = { mojo = "mojo" },
})
local function add_mojo_parser()
  require("nvim-treesitter.parsers").mojo = {
    install_info = {
      url = "https://github.com/lsh/tree-sitter-mojo",
      branch = "main",
    },
  }
end
add_mojo_parser()
vim.api.nvim_create_autocmd("User", {
  pattern = "TSUpdate",
  callback = add_mojo_parser,
})

-- bash
vim.filetype.add({
  extension = { sh = "bash", },
})

local ts = require("nvim-treesitter")
ts.setup({})

-- Replace the installed C++ queries with our own, regardless of runtimepath order.
local cpp_queries = vim.fn.stdpath("config") .. "/after/queries/cpp"
for _, name in ipairs({ "highlights", "folds" }) do
  local lines = vim.fn.readfile(cpp_queries .. "/" .. name .. ".scm")
  vim.treesitter.query.set("cpp", name, table.concat(lines, "\n"))
end
-- Injected languages could still add their own highlights and folds.
vim.treesitter.query.set("cpp", "injections", "")

require("nvim-ts-autotag").setup()

local parsers = { "bash", "c", "cpp", "faust", "go", "java", "javascript", "lua", "matlab", "mojo", "markdown",
                  "markdown_inline", "python", "rust", "toml", "tsx", "typescript", "vim", "yaml", "zig" }
ts.install(parsers)

local cpp_syntax = vim.api.nvim_create_augroup("CppInitialSyntax", {})
vim.api.nvim_create_autocmd("FileType", {
  pattern = vim.list_extend({ "javascriptreact", "typescriptreact" }, parsers),
  callback = function(ev)
    local buf = ev.buf
    if not vim.treesitter.get_parser(buf, nil, { error = false }) then return end
    vim.treesitter.start(buf)
    if ev.match ~= "cpp" or not vim.g.syntax_on then return end

    -- Color ordinary C++ immediately; our query only covers dialect-specific tokens.
    vim.bo[buf].syntax = "ON"
    vim.api.nvim_clear_autocmds({ group = cpp_syntax, buffer = buf })
    vim.api.nvim_create_autocmd("LspTokenUpdate", {
      group = cpp_syntax,
      buffer = buf,
      once = true,
      callback = function()
        -- Semantic tokens are applied during redraw, so change syntax afterward.
        vim.schedule(function()
          if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype == "cpp" and vim.bo[buf].syntax == "ON" then
            vim.bo[buf].syntax = ""
          end
        end)
      end,
    })
  end,
})

-- stylua: ignore end
