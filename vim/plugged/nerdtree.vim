" Plain Vim only; Neovim mappings are in nvim-extras.vim
if has('nvim')
  finish
endif

nnoremap <leader>d :NERDTreeToggle<CR>

let NERDTreeHighlightCursorline =0
let NERDTreeMinimalUI        = 1
let NERDTreeDirArrows        = 1
let NERDTreeAutoDeleteBuffer = 1
let NERDTreeWinSize          = 31
