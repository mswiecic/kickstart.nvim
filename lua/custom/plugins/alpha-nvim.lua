vim.pack.add {
  'https://github.com/echasnovski/mini.icons',
  'https://github.com/goolord/alpha-nvim',
}

local alpha = require 'alpha'
local dashboard = require 'alpha.themes.dashboard'
dashboard.section.header.val = {

  '   ███▄ ▄███▓ ▄▄▄      ▄▄▄██▀▀▀██ ▄█▀▓█████  ██▓  ██▒   █▓ ██▓ ███▄ ▄███▓ ',
  '  ▓██▒▀█▀ ██▒▒████▄      ▒██   ██▄█▒ ▓█   ▀ ▓██▒ ▓██░   █▒▓██▒▓██▒▀█▀ ██▒ ',
  '  ▓██    ▓██░▒██  ▀█▄    ░██  ▓███▄░ ▒███   ▒██░  ▓██  █▒░▒██▒▓██    ▓██░ ',
  '  ▒██    ▒██ ░██▄▄▄▄██▓██▄██▓ ▓██ █▄ ▒▓█  ▄ ▒██░   ▒██ █░░░██░▒██    ▒██  ',
  '  ▒██▒   ░██▒ ▓█   ▓██▒▓███▒  ▒██▒ █▄░▒████▒░██████▒▒▀█░  ░██░▒██▒   ░██▒ ',
  '  ░ ▒░   ░  ░ ▒▒   ▓▒█░▒▓▒▒░  ▒ ▒▒ ▓▒░░ ▒░ ░░ ▒░▓  ░░ ▐░  ░▓  ░ ▒░   ░  ░ ',
  '  ░  ░      ░  ▒   ▒▒ ░▒ ░▒░  ░ ░▒ ▒░ ░ ░  ░░ ░ ▒  ░░ ░░   ▒ ░░  ░      ░ ',
  '  ░      ░     ░   ▒   ░ ░ ░  ░ ░░ ░    ░     ░ ░     ░░   ▒ ░░      ░    ',
  '         ░         ░  ░░   ░  ░  ░      ░  ░    ░  ░   ░   ░         ░    ',
  '                                                   ░                      ',
  '                                                                          ',
}
dashboard.section.buttons.val = {
  dashboard.button('f', '󰮗  > Find file', ':cd $HOME | Telescope find_files<CR>'),
  dashboard.button('g', '  > Find text', ':Telescope live_grep<CR>'),
  dashboard.button('r', '  > Recent', ':Telescope oldfiles<CR>'),
  dashboard.button('e', '  > New file', ':ene <BAR> startinsert <CR>'),
  dashboard.button('s', '󰁯  > Restore session', ":lua require('persistence').load()<CR>"),
  dashboard.button('l', '󰦛  > Last session', ":lua require('persistence').load { last = true }<CR>"),
  dashboard.button('c', '  > Settings', ':e $MYVIMRC | :cd %:p:h | wincmd k | pwd<CR>'),
  dashboard.button('m', '󰏖  > Manage LSP servers', ':Mason<CR>'),
  dashboard.button('q', '󰅚  > Quit NVIM', ':qa<CR>'),
}

-- Footer: how many plugins vim.pack manages, and the Neovim version
local v = vim.version()
dashboard.section.footer.val = {
  ('󱐋 %d plugins  ·  Neovim %d.%d.%d'):format(#vim.pack.get(), v.major, v.minor, v.patch),
}
dashboard.section.footer.opts.hl = 'Comment'

alpha.setup(dashboard.opts)
