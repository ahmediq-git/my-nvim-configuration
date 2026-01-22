-- Press Enter in NvimTree to preview
vim.cmd([[
  autocmd FileType NvimTree nnoremap <buffer> <CR> :lua OpenInKitty()<CR>
]])
