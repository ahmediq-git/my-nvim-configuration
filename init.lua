-- Bootstrap lazy.nvim
vim.opt.rtp:prepend(vim.fn.stdpath("data") .. "/lazy/lazy.nvim")

 -- Load configuration
require("config")

-- Setup lazy.nvim with plugin specs from lua/plugins/
require("lazy").setup("plugins")
