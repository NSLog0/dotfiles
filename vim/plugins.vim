call plug#begin()
Plug 'leafgarland/typescript-vim'
Plug 'pangloss/vim-javascript'
Plug 'maxmellon/vim-jsx-pretty'
Plug 'airblade/vim-gitgutter'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'dense-analysis/ale'
if !has('nvim')
  " Neovim uses snacks (indent, explorer, picker) and nvim-autopairs instead
  Plug 'Yggdroot/indentLine'
  Plug 'scrooloose/nerdtree'
  Plug 'Xuyuanp/nerdtree-git-plugin'
  Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
  Plug 'junegunn/fzf.vim'
  Plug 'jiangmiao/auto-pairs'
  Plug 'tpope/vim-commentary' " built into Neovim as gc
endif
Plug 'tpope/vim-sleuth'
Plug 'tpope/vim-fugitive'
Plug 'janko-m/vim-test'
Plug 'junegunn/vim-emoji'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'junegunn/vim-easy-align'
Plug 'hashivim/vim-terraform'
Plug 'folke/tokyonight.nvim'
if has('nvim')
  Plug 'folke/snacks.nvim'
  Plug 'coder/claudecode.nvim'
  Plug 'folke/which-key.nvim'
  Plug 'dlyongemallo/diffview-plus.nvim'
  Plug 'MeanderingProgrammer/render-markdown.nvim'
  Plug 'windwp/nvim-autopairs'
endif
call plug#end()
