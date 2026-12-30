nnoremap <leader>ff :ALEFix<CR>
let g:ale_fixers = {
      \ '*': ['remove_trailing_lines', 'trim_whitespace'],
      \  'javascript': ['eslint','prettier'],
      \  'typescript': ['eslint','prettier'],
      \  'javascriptreact': ['eslint','prettier'],
      \  'typescriptreact': ['eslint','prettier'],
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
