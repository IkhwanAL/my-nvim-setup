require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")
map("n", "<leader>cd", function()
  vim.diagnostic.open_float()
end, { desc = "Show diagnostics" })-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
