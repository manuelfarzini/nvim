-- TODO: to be refactored

-- Highligh on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Yank highlight",
  pattern = "*",
  group = vim.api.nvim_create_augroup("YankHiglight", { clear = true }),
  callback = function() vim.highlight.on_yank({
    timeout = 40,
    higroup = "IncSearch",
  }) end,
})
--

-- Match brackets
vim.api.nvim_create_augroup("MatchBrackets", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = "MatchBrackets",
  pattern = { "cpp", "html", "xml", "java" },
  callback = function() vim.opt_local.matchpairs:append("<:>") end,
})
--

-- C++ no highlighting at all (treesitter, semantic tokens and legacy syntax)
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("CppNoHighlights", { clear = true }),
  pattern = "cpp",
  callback = function(args)
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(args.buf) then return end
      vim.api.nvim_buf_call(args.buf, function()
        vim.bo.syntax = ""
        vim.cmd("syntax clear")
      end)
    end)
  end,
})
--

-- Config for setup repository
vim.api.nvim_create_user_command("Setup", function()
    vim.env.GIT_DIR = vim.fn.expand("~/.setup")
    vim.env.GIT_WORK_TREE = vim.fn.expand("~")
    vim.cmd.edit()
end, {})
--
