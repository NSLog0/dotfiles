syntax on
set mouse=a

set encoding=utf-8 " file encode
set laststatus=2
set backspace=indent,eol,start " fix backspace notworking
set ruler " display status line/colmun number at buttom
set hls
set wildmenu
set noswapfile
set guifont=FuraMono\ Nerd\ Font\ Mono:h14
set number
set spell spelllang=en_us
set nowrap
set termguicolors
set t_Co=256
set regexpengine=1
set cursorline
set synmaxcol=128
" syntax sync minlines=256
set re=0
set autoread
"ignore case when searching.
set ignorecase

" Automatic word wrapping
set tw=90
set modelines=10 " file level vim config
set tabstop=2 shiftwidth=2 softtabstop=2 smarttab expandtab nocindent autoindent

" file setting
autocmd FileType python setlocal tabstop=4 shiftwidth=4 softtabstop=4 smarttab expandtab nocindent autoindent
autocmd BufEnter *.{js,jsx,ts,tsx,py} :syntax sync fromstart
autocmd BufLeave *.{js,jsx,ts,tsx,py} :syntax sync clear

" Dedicated venv (pynvim, jedi-language-server, autopep8), so Homebrew upgrades can't break it.
" Recreate: uv venv --python 3.13 --managed-python ~/.local/share/nvim/python
"           uv pip install --python ~/.local/share/nvim/python/bin/python pynvim jedi-language-server autopep8
let g:python3_host_prog = expand('~/.local/share/nvim/python/bin/python')

" WSL: copy and paste through the Windows clipboard, for both "* and "+.
" clip.exe reads UTF-16; plain UTF-8 would garble Thai text.
if has('nvim') && has('wsl') && executable('clip.exe')
  let s:copy = ['sh', '-c', 'iconv -f UTF-8 -t UTF-16LE | clip.exe']
  let s:paste = ['sh', '-c', 'powershell.exe -NoLogo -NoProfile -NonInteractive -Command "[Console]::OutputEncoding = [Text.Encoding]::UTF8; [Console]::Write((Get-Clipboard -Raw))" | tr -d "\r"']
  let g:clipboard = {
        \ 'name': 'wsl-windows',
        \ 'copy': {'+': s:copy, '*': s:copy},
        \ 'paste': {'+': s:paste, '*': s:paste},
        \ 'cache_enabled': 0
        \}
endif

" for set vim-polyglot
" set nocompatible

" let g:python_host_prog = '/usr/bin/python2'
" let g:python3_host_prog = '/usr/local/bin/python'
