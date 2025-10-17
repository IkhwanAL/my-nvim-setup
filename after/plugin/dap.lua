local dap = require("dap")

-- Global keymaps for debugging
vim.keymap.set("n", "<leader>5", dap.continue, { desc = "DAP continue" })
vim.keymap.set("n", "<leader>6", dap.step_over, { desc = "DAP step over" })
vim.keymap.set("n", "<leader>7", dap.step_into, { desc = "DAP step into" })
vim.keymap.set("n", "<leader>8", dap.step_out, { desc = "DAP step out" })
vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "DAP toggle breakpoint" })

vim.keymap.set("n", "<leader>mM", function()
  dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "DAP conditional breakpoint" })

vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "DAP open REPL" })
