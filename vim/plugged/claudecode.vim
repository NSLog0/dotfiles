" Claude Code inside Neovim (coder/claudecode.nvim)
if !has('nvim') || !isdirectory(get(get(g:plugs, 'claudecode.nvim', {}), 'dir', ''))
  finish
endif

lua require("claudecode").setup({})

nnoremap <leader>cc <cmd>ClaudeCode<CR>
nnoremap <leader>cf <cmd>ClaudeCodeFocus<CR>
nnoremap <leader>cr <cmd>ClaudeCode --resume<CR>
nnoremap <leader>cb <cmd>ClaudeCodeAdd %<CR>
xnoremap <leader>cs <cmd>ClaudeCodeSend<CR>
nnoremap <leader>cy <cmd>ClaudeCodeDiffAccept<CR>
nnoremap <leader>cn <cmd>ClaudeCodeDiffDeny<CR>
" From Claude's terminal back to the code window
tnoremap <C-q> <C-\><C-n><C-w>p
