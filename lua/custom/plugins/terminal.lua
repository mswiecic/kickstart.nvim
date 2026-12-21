-- Terminal shortcuts. `botright` makes the new window span the full width,
-- no matter which window is focused when the keymap is pressed.

-- Plain terminal, as a full-width bar at the bottom
vim.keymap.set('n', '<leader>ct', '<Cmd>botright 15split | terminal<CR>i', { desc = '[T]erminal in a bottom bar' })

-- Claude Code, in the same full-width bottom bar
vim.keymap.set('n', '<leader>ch', '<Cmd>botright 20split | terminal claude<CR>i', { desc = 'Claude in a bottom bar ([H]orizontal)' })

-- Claude Code, in a vertical split
vim.keymap.set('n', '<leader>cc', '<Cmd>vsplit | terminal claude<CR>i', { desc = 'Open [C]laude [C]ode in a split' })
