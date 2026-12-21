-- Claude Code in a Neovim terminal split (no plugin needed)
vim.keymap.set('n', '<leader>cc', '<Cmd>vsplit | terminal claude<CR>i', { desc = 'Open [C]laude [C]ode in a split' })
