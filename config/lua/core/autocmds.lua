local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

autocmd({ "TextYankPost", "TextPutPost" }, {
  desc = "Highlight yanked/put text",
  group = augroup("highlight_op", { clear = true }),
  pattern = "*",
  callback = function()
    vim.hl.hl_op()
  end,
})

autocmd("FileType", {
  pattern = "gitcommit",
  callback = function()
    vim.opt_local.spell = true
  end,
})
