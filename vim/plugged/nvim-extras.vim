" Neovim-only extras: snacks, autopairs, which-key, diffview, render-markdown
if !has('nvim')
  finish
endif
" Skip until everything is installed, e.g. on the first :PlugInstall
for s:name in ['snacks.nvim', 'nvim-autopairs', 'which-key.nvim', 'render-markdown.nvim']
  if !isdirectory(get(get(g:plugs, s:name, {}), 'dir', ''))
    finish
  endif
endfor

" Keep undo history after closing a file, except for files likely to hold secrets
set undofile
autocmd BufReadPre,BufNewFile .env*,*.local,*.pem,*.key,/tmp/*,/private/tmp/* setlocal noundofile

nnoremap <silent> <leader>gv <cmd>DiffviewOpen<CR>
nnoremap <silent> <leader>gl <cmd>lua Snacks.picker.git_log()<CR>
nnoremap <silent> <leader>u <cmd>lua Snacks.picker.undo()<CR>

nnoremap <silent> <leader>d <cmd>lua Snacks.explorer()<CR>
nnoremap <silent> <leader>find <cmd>lua Snacks.picker.files({ hidden = true, follow = true })<CR>
nnoremap <silent> <leader>a <cmd>lua Snacks.picker.grep()<CR>
xnoremap <silent> <leader>a <cmd>lua Snacks.picker.grep_word()<CR>
" In the file explorer, send the file under the cursor to Claude
autocmd FileType snacks_picker_list nnoremap <buffer> <silent> <leader>cs <cmd>ClaudeCodeTreeAdd<CR>

lua << LUA
require("snacks").setup({
  bigfile = { enabled = true },
  indent = { enabled = true },
  explorer = { enabled = true },
  picker = { enabled = true },
  dashboard = {
    enabled = true,
    -- The default "startup" section needs lazy.nvim, so list the sections here
    sections = {
      { section = "header" },
      { section = "keys", gap = 1, padding = 1 },
      { title = "Recent files", section = "recent_files", cwd = true, indent = 2, padding = 1 },
      { title = "Projects", section = "projects", indent = 2, padding = 1 },
    },
  },
})

require("render-markdown").setup({})

-- <CR> is shared: accept the coc completion if its menu is open, else let
-- autopairs open an indented block. This replaces the mapping in coc.vim.
local autopairs = require("nvim-autopairs")
autopairs.setup({ map_cr = false, disable_filetype = { "snacks_picker_input", "snacks_input" } })
vim.keymap.set("i", "<CR>", function()
  if vim.fn["coc#pum#visible"]() ~= 0 then
    return vim.fn["coc#pum#confirm"]()
  end
  return autopairs.autopairs_cr()
end, { expr = true, replace_keycodes = false, silent = true })

-- Descriptions shown after pressing <leader>. Mappings are defined elsewhere.
local wk = require("which-key")
wk.setup({ delay = 400 })
wk.add({
  { "<leader>w", desc = "บันทึกไฟล์" },
  { "<leader>q", desc = "ปิดหน้าต่าง" },
  { "<leader>d", desc = "เปิด/ปิด file tree" },
  { "<leader>a", desc = "ค้นหาข้อความทั้งโปรเจค" },
  { "<leader>u", desc = "ประวัติ undo" },
  { "<leader>/", desc = "comment / uncomment" },
  { "<leader>e", desc = "copy ไป clipboard", mode = "x" },
  { "<leader>tab", desc = "ย้ายหน้าต่างไป tab ใหม่" },
  { "<leader>f", group = "ไฟล์ / format" },
  { "<leader>ff", desc = "จัดรูปแบบโค้ด" },
  { "<leader>find", desc = "ค้นหาไฟล์" },
  { "<leader>g", group = "git" },
  { "<leader>gs", desc = "status" },
  { "<leader>gd", desc = "diff ไฟล์นี้" },
  { "<leader>gb", desc = "blame" },
  { "<leader>gv", desc = "diff ทุกไฟล์" },
  { "<leader>gl", desc = "git log" },
  { "<leader>h", group = "git hunk" },
  { "<leader>hp", desc = "ดูจุดที่แก้" },
  { "<leader>hs", desc = "stage จุดนี้" },
  { "<leader>hu", desc = "ย้อนจุดนี้กลับ" },
  { "<leader>t", group = "test / tab" },
  { "<leader>ttn", desc = "test ใกล้เคอร์เซอร์" },
  { "<leader>ttf", desc = "test ทั้งไฟล์" },
  { "<leader>tts", desc = "test ทั้งหมด" },
  { "<leader>c", group = "Claude" },
  { "<leader>cc", desc = "เปิด/ปิด Claude" },
  { "<leader>cf", desc = "ไปหน้าต่าง Claude" },
  { "<leader>cr", desc = "ทำ session เก่าต่อ" },
  { "<leader>cb", desc = "ส่งไฟล์นี้ให้ Claude" },
  { "<leader>cs", desc = "ส่งส่วนที่เลือกให้ Claude", mode = "x" },
  { "<leader>cy", desc = "รับ diff" },
  { "<leader>cn", desc = "ไม่รับ diff" },
  { "<leader>bbt", desc = "เปิด terminal ด้านล่าง" },
  { "<leader>sr", desc = "โหลด config ใหม่" },
})
LUA
