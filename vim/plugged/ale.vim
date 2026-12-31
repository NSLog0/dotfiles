" JS/TS: indent and spacing from TypeScript's own formatter, then eslint --fix.
" Everything else: the ALE fixers below.
function! s:format() abort
  if &filetype =~# '^\(javascript\|typescript\)' && get(g:, 'coc_service_initialized', 0)
        \ && CocAction('hasProvider', 'format')
    call CocAction('format')
  endif
  ALEFix
endfunction
nnoremap <silent> <leader>ff :call <SID>format()<CR>
let g:ale_fixers = {
      \ '*': ['remove_trailing_lines', 'trim_whitespace'],
      \  'javascript': ['eslint'],
      \  'typescript': ['eslint'],
      \  'javascriptreact': ['eslint'],
      \  'typescriptreact': ['eslint'],
      \  'python': ['autopep8'],
      \  'scss': ['stylelint'],
      \  'ruby': ['rubocop'],
      \  'html': ['alex'],
      \  'erb': ['erb'],
      \  'go': ['gofmt']
      \}
" coc.nvim reports problems for these; ALE only fixes them (<leader>ff)
let g:ale_linters = {
      \  'javascript': [],
      \  'typescript': [],
      \  'javascriptreact': [],
      \  'typescriptreact': [],
      \  'python': []
      \}
" autopep8 from the dedicated Python venv (see settings.vim)
let g:ale_python_autopep8_executable = expand('~/.local/share/nvim/python/bin/autopep8')
let g:ale_python_autopep8_use_global = 1
let g:ale_sign_error  = emoji#for('collision')
let g:ale_sign_warning = emoji#for('bulb')
let g:ale_disable_lsp = 1
let g:ale_sign_column_always = 1
