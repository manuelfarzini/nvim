vim.opt.messagesopt:append("timeout:4500")
require("vim._core.ui2").enable({
  msg = { pager = { height = 0.5 } },
})

require("config")
require("symbols")
