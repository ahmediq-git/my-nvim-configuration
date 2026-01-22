-- Git Worktree keymaps
local ok, telescope = pcall(require, 'telescope')
if ok then
  telescope.load_extension('git_worktree')
end
vim.keymap.set('n', '<leader>gw', "<cmd>Telescope git_worktree list_worktrees<cr>", {desc='List worktrees'})
vim.keymap.set('n', '<leader>gC', "<cmd>lua require('git-worktree').create_worktree()<cr>", {desc='Create worktree'})
vim.keymap.set('n', '<leader>gR', "<cmd>lua require('git-worktree').change_worktree()<cr>", {desc='Switch worktree'})
vim.keymap.set('n', '<leader>gD', "<cmd>lua require('git-worktree').delete_worktree()<cr>", {desc='Delete worktree'})
