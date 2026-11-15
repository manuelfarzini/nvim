vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local function on_attach(buf)
  local api = require("nvim-tree.api")
  api.map.on_attach.default(buf)

  local function map(key, action)
    vim.keymap.set("n", key, action, { buffer = buf, silent = true, nowait = true })
  end

  map("<Esc>", "<Esc>")
  map("h", api.node.navigate.parent_close)
  map("l", api.node.open.edit)
end

require("nvim-tree").setup({
  on_attach = on_attach,
  sync_root_with_cwd = true,
  update_focused_file = { enable = true },

  renderer = {
    add_trailing = true,
    full_name = true,
    symlink_destination = false,
    root_folder_label = function() return "../" end,
    indent_markers = { enable = true, icons = { item = "├" } },
    icons = {
      show = { file = false, folder = false, git = false },
      glyphs = { folder = { arrow_closed = "–", arrow_open = "·" } },
    },
  },

  actions = {
    open_file = { window_picker = { enable = false } },
    file_popup = { open_win_config = { border = "single" } },
  },

  filters = {
    custom = { ".DS_Store" },
    git_ignored = false,
  },
})

vim.keymap.set("n", "<leader>ee", "<Cmd>NvimTreeToggle<CR>", { desc = "Toggle file exp" })
vim.keymap.set("n", "<leader>ec", "<Cmd>NvimTreeCollapse<CR>", { desc = "Collapse file exp" })
