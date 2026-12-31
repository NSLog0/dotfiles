if has('nvim')
  " Neovim's built-in commenting
  nmap <leader>/ gcc
  xmap <leader>/ gc
else
  noremap <leader>/ :Commentary<CR>
endif
