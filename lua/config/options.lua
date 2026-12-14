-- General
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.o.cmdheight = 0
vim.o.autoread = true
vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"
vim.opt.completeopt = "menuone,noinsert,noselect"
vim.lsp.log.set_level("OFF")
--

-- Miscellaneous
vim.opt.scrolloff = 8
vim.opt.showmode = false
vim.opt.inccommand = "split"
--

-- Visual settings
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.signcolumn = "yes"
--

-- Search settings
vim.opt.ignorecase = true
vim.opt.smartcase = true
--

-- Editor
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.formatoptions:remove("o")
vim.o.textwidth = 110
vim.o.wrapmargin = 110
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.wrap = false
--

-- Language specific
local function set_tab_size(filetypes, size)
  vim.api.nvim_create_autocmd("FileType", {
    pattern = filetypes,
    callback = function()
      vim.opt.tabstop = size
      vim.opt.shiftwidth = size
    end,
  })
end
set_tab_size({ "c", "java", "lua", "sh", "json", "go", "html", "css", "py", "scm" }, 2)
set_tab_size({ "cpp", "zig", "c3", "mojo" }, 4)
--

-- Hover
vim.o.winborder = "rounded"
--

-- Cursor
vim.opt.guicursor = table.concat({
  "n-v-c:block",
  "i-ci:ver25",
  "t:ver25",
  "r-cr:hor20",
  "o:hor50",
  "sm:block",
  "a:blinkwait0-blinkoff0-blinkon0",
}, ",")
--

-- Restore settings
vim.opt.undofile = true
vim.opt.undodir = "~/.config/nvim/undodir/"
vim.opt.undolevels = 400
vim.opt.swapfile = false
--

-- Split windows
vim.opt.splitright = true
vim.opt.splitbelow = true
--

-- Timeout
vim.opt.timeoutlen = 300
--

-- Diagnostics
vim.diagnostic.config({
  float = { header = "", prefix = "", suffix = "",
            max_width = math.floor(vim.o.columns * 0.8), max_height = math.floor(vim.o.lines * 0.4),
            format = function(diagnostic) return string.format(" %s \n", diagnostic.message) end, },
})
--
