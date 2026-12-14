-- Miscellaneous
vim.keymap.set("n", "U", "<C-r>", { desc = "Redo" })

vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "No highlight" })

vim.keymap.set("n", "gp", "`[v`]", { desc = "Select pasted" })
vim.keymap.set("n", "<leader><leader>a", "ggVG", { desc = "Select all" })

-- XXX: think about this
-- vim.keymap.set("n", "H", "<C-u>zz")
-- vim.keymap.set("n", "L", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-d>", "<C-d>zz")

vim.keymap.set("n", "<C-i>", "<C-o>")
vim.keymap.set("n", "<C-o>", "<C-i>")

vim.keymap.set("n", "<leader>rw", [[:%s/\C\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word" })
--

-- Commandline scroll
vim.keymap.set("c", "<M-j>", "<Down>")
vim.keymap.set("c", "<M-k>", "<Up>")
--

-- Splits
vim.keymap.set("n", "<leader>sh", ":split<CR>", { desc = "Split horizzontally" })
vim.keymap.set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split vertically" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to split above" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to split below" })
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left split" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right split" })
vim.keymap.set("n", "<M-S-h>", ":vertical resize -4<CR>", { desc = "Resize left" })
vim.keymap.set("n", "<M-S-j>", ":resize -4<CR>", { desc = "Resize down" })
vim.keymap.set("n", "<M-S-k>", ":resize +4<CR>", { desc = "Resize up" })
vim.keymap.set("n", "<M-S-l>", ":vertical resize +4<CR>", { desc = "Resize right" })
vim.keymap.set("n", "<M-e>", "<C-w>=", { desc = "Equalize split sizes" })
vim.keymap.set("n", "<leader>sH", "<C-w>k<C-w>K", { desc = "Change split view to hori" })
vim.keymap.set("n", "<leader>sV", "<C-w>k<C-w>H", { desc = "Change split view to vert" })
vim.keymap.set("n", "<leader>sc", "<C-w>c", { desc = "Close current split" })
--

-- Quickfix
vim.keymap.set("n", "qo", ":copen<CR>", { desc = "Quickfix" })
vim.keymap.set("n", "qc", ":cclose<CR>", { desc = "Close quickfix" })
--

-- Clipboard: preserve the unnamed and yank registers
local function visual_clipboard(op)
  local reg_quote = vim.fn.getreg('"')
  local type_quote = vim.fn.getregtype('"')
  local reg0 = vim.fn.getreg("0")
  local type0 = vim.fn.getregtype("0")
  vim.cmd([[normal! "+]] .. op)
  vim.fn.setreg('"', reg_quote, type_quote)
  vim.fn.setreg("0", reg0, type0)
end
vim.keymap.set("n", "<leader>y", [["+y]], { desc = "Yank to +" })
vim.keymap.set("v", "<leader>y", function() visual_clipboard("y") end, { desc = "Yank to +" })
vim.keymap.set("v", "<leader>d", function() visual_clipboard("d") end, { desc = "Delete to +" })
--

-- Snippets
vim.keymap.set( "n", "<leader>id",
  "o/*<Esc>a<Space><Esc>40.a*<Esc>o*<Esc>o*/<Esc>0xkxli<Space><Esc>lR",
  { silent = true, desc = "Insert spec" })

vim.keymap.set("n", "<leader>is", "o**/<Esc>O/**<Esc>jO<Tab>", { silent = true, desc = "Insert spec" })
--
