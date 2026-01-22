-- Nvim-Tree keybindings
vim.api.nvim_set_keymap("n", "<C-n>", ":NvimTreeToggle<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>e", ":NvimTreeFocus<CR>", { noremap = true, silent = true })

-- Image/PDF preview
vim.api.nvim_set_keymap("n", "<leader>p", ":lua OpenInKitty()<CR>", { noremap = true, silent = true })
