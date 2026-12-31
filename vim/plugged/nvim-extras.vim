" Neovim-only extras: snacks, which-key, diffview, render-markdown, smear-cursor
if !has('nvim') || !isdirectory(get(get(g:plugs, 'which-key.nvim', {}), 'dir', ''))
  finish
endif

nnoremap <silent> <leader>gv <cmd>DiffviewOpen<CR>
nnoremap <silent> <leader>u <cmd>lua Snacks.picker.undo()<CR>

" auto-pairs cannot wrap the Lua <CR> mapping in snacks' input windows
autocmd FileType snacks_picker_input,snacks_input let b:autopairs_loaded = 1

lua << LUA
require("snacks").setup({
  bigfile = { enabled = true },
  indent = { enabled = true },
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

-- "Fire hazard" preset from the smear-cursor README. :SmearCursorToggle turns it off.
require("smear_cursor").setup({
  cursor_color = "#ff4000",
  particles_enabled = true,
  stiffness = 0.5,
  trailing_stiffness = 0.2,
  trailing_exponent = 5,
  damping = 0.6,
  gradient_exponent = 0,
  gamma = 1,
  never_draw_over_target = true,
  hide_target_hack = true,
  particle_spread = 1,
  particles_per_second = 500,
  particles_per_length = 50,
  particle_max_lifetime = 800,
  particle_max_initial_velocity = 20,
  particle_velocity_from_cursor = 0.5,
  particle_damping = 0.15,
  particle_gravity = -50,
  min_distance_emit_particles = 0,
})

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
