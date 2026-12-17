-- Highlight on yank
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Yank highlight",
  group = vim.api.nvim_create_augroup("YankHighlight", {}),
  callback = function() vim.hl.hl_op({ timeout = 40 }) end,
})
--

-- Match brackets
vim.api.nvim_create_autocmd("FileType", {
  group = vim.api.nvim_create_augroup("MatchBrackets", {}),
  pattern = { "cpp", "html", "xml", "java" },
  callback = function() vim.opt_local.matchpairs:append("<:>") end,
})
--

--

-- Config for setup repository
vim.api.nvim_create_user_command("Setup", function()
    vim.env.GIT_DIR = vim.fn.expand("~/.setup")
    vim.env.GIT_WORK_TREE = vim.fn.expand("~")
    vim.cmd.edit()
end, {})
--
