local keymap = vim.keymap.set

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Standed operations
local mc_ns = vim.api.nvim_create_namespace("nvim.multicursor")
keymap("n", "<ESC>", function()
  vim.cmd.nohlsearch()
  vim.api.nvim_buf_clear_namespace(0, mc_ns, 0, -1)
end, { desc = "Clear highlight and multicursors" })
keymap("n", "<C-s>", "<cmd>w<cr>", { desc = "Write" })
keymap("n", "<C-q>", "<cmd>q<cr>", { desc = "Quit" })
keymap("n", "<leader>q", "<cmd>qa<cr>", { desc = "Quit all" })

-- Tabs
keymap("n", "<leader><tab>n", "<cmd>tabnew<cr>", { desc = "New Tab" })
keymap("n", "<leader><tab>f", "<cmd>tabfirst<cr>", { desc = "First Tab" })
keymap("n", "<leader><tab>l", "<cmd>tablast<cr>", { desc = "Last Tab" })
keymap("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
keymap("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })
keymap("n", "<leader><tab>o", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
keymap("n", "<leader><tab>c", "<cmd>tabclose<cr>", { desc = "Close Tab" })

-- Cmdline
keymap("c", "<C-p>", "<Up>")
keymap("c", "<C-n>", "<Down>")
keymap("c", "<C-a>", "<Home>")

-- Clipboard
keymap({ "n", "x" }, "<leader>y", '"+y', { desc = "Yank to clipboard" })
keymap({ "n", "x" }, "<leader>p", '"+p', { desc = "Paste from clipboard" })
