call plug#begin()
Plug 'leafgarland/typescript-vim'
Plug 'pangloss/vim-javascript'
Plug 'maxmellon/vim-jsx-pretty'
Plug 'scrooloose/nerdtree'
Plug 'Xuyuanp/nerdtree-git-plugin'
Plug 'airblade/vim-gitgutter'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'tpope/vim-commentary'
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'dense-analysis/ale'
if !has('nvim')
  Plug 'Yggdroot/indentLine' " Neovim uses snacks.indent
endif
Plug 'tpope/vim-sleuth'
Plug 'tpope/vim-fugitive'
Plug 'janko-m/vim-test'
Plug 'junegunn/gv.vim'
Plug 'junegunn/vim-emoji'
Plug 'neoclide/coc.nvim', {'branch': 'release'}
Plug 'jiangmiao/auto-pairs'
Plug 'junegunn/vim-easy-align'
Plug 'sainnhe/everforest'
Plug 'arcticicestudio/nord-vim'
Plug 'hashivim/vim-terraform'
Plug 'folke/tokyonight.nvim'
if has('nvim')
  Plug 'folke/snacks.nvim'
  Plug 'coder/claudecode.nvim'
  Plug 'folke/which-key.nvim'
  Plug 'dlyongemallo/diffview-plus.nvim'
  Plug 'MeanderingProgrammer/render-markdown.nvim'
  Plug 'sphamba/smear-cursor.nvim'
endif
call plug#end()
