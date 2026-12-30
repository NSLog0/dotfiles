function! s:show_documentation()
  if (index(['vim','help'], &filetype) >= 0)
    execute 'h '.expand('<cword>')
  else
    call CocAction('doHover')
  endif
endfunction

" Press Tab and Shift+Tab and navigate around completion selections
function! s:check_back_space() abort
  let col = col('.') -1
  return !col || getline('.')[col - 1] =~ '\s'
endfunction

set hidden
set nobackup
set nowritebackup
" set cmdheight=2
set updatetime=200
set shortmess+=c
set signcolumn=yes

nmap <silent> gd <Plug>(coc-definition)
nmap <silent> gy <Plug>(coc-type-definition)
nmap <silent> gi <Plug>(coc-implementation)
nmap <silent> gr <Plug>(coc-references)
nmap <silent> [g <Plug>(coc-diagnostic-prev)
nmap <silent> ]g <Plug>(coc-diagnostic-next)
nnoremap <silent> K :call <SID>show_documentation()<CR>
" inoremap <expr> <S-Tab> pumvisible() ? "\<C-n>" : "\<S-Tab>"
inoremap <silent><expr> <Tab>
  \ pumvisible() ? "\<C-n>" :
  \ <SID>check_back_space() ? "\<Tab>" :
  \ coc#refresh()
inoremap <silent><expr> <S-Tab>
  \ pumvisible() ? "\<C-p>" :
  \ <SID>check_back_space() ? "\<S-Tab>" :
  \ coc#refresh()


" Make <CR> to accept selected completion item or notify coc.nvim to format
" <C-g>u breaks current undo, please make your own choice
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"
" Press Enter to select completion items or expand snippets
" inoremap <silent><expr> <CR>
"   \ pumvisible() ? "\<C-y>" :
"   \ "\<C-g>u\<CR>"

let g:coc_global_extensions = [
      \ 'coc-tsserver',
      \ 'coc-css',
      \ 'coc-json',
      \ 'coc-jedi',
      \ 'coc-snippets',
      \ 'coc-go',
      \ 'coc-yank',
      \ 'coc-yaml',
      \ 'coc-vimlsp',
      \ '@raidou/coc-prettier-v3',
      \ 'coc-eslint',
      \ 'coc-highlight',
      \ 'coc-html']
" jedi from the dedicated Python venv (see settings.vim)
if executable(expand('~/.local/share/nvim/python/bin/jedi-language-server'))
  call coc#config('jedi.executable.command', expand('~/.local/share/nvim/python/bin/jedi-language-server'))
endif
" Trusted TypeScript kept outside any project. Do not enable tsserver.useLocalTsdk:
" it runs code from node_modules of whatever project is opened. This variable also
" takes precedence over a project's own .vim/coc-settings.json at startup.
if filereadable(expand('~/.local/share/nvim/typescript/node_modules/typescript/bin/tsc'))
  let g:Coc_tsserver_path = expand('~/.local/share/nvim/typescript/node_modules/typescript/bin/tsc')
endif
" Use Tab to jump to next snippet placeholder
let g:coc_snippet_next = '<S-Tab>'

autocmd CursorHold * silent call CocActionAsync('highlight')

command! -nargs=0 Prettier :CocCommand prettier.formatFile

" " Mappings for CoCList
" " Show all diagnostics.
" nnoremap <silent><nowait> <space>a  :<C-u>CocList diagnostics<cr>
" " Manage extensions.
" nnoremap <silent><nowait> <space>e  :<C-u>CocList extensions<cr>
" " Show commands.
" nnoremap <silent><nowait> <space>c  :<C-u>CocList commands<cr>
" " Find symbol of current document.
" nnoremap <silent><nowait> <space>o  :<C-u>CocList outline<cr>
" " Search workspace symbols.
" nnoremap <silent><nowait> <space>s  :<C-u>CocList -I symbols<cr>
" " Do default action for next item.
" nnoremap <silent><nowait> <space>j  :<C-u>CocNext<CR>
" " Do default action for previous item.
" nnoremap <silent><nowait> <space>k  :<C-u>CocPrev<CR>
" " Resume latest coc list.
" nnoremap <silent><nowait> <space>p  :<C-u>CocListResume<CR>

" set statusline^=%{coc#status()}%{get(b:,'coc_current_function','')}
