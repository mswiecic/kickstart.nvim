-- Session management: restores the open buffers and the window layout per directory.
-- The session is saved automatically on exit; these keymaps restore it.
vim.pack.add { 'https://github.com/folke/persistence.nvim' }

require('persistence').setup()

local persistence = require 'persistence'

vim.keymap.set('n', '<leader>qs', function() persistence.load() end, { desc = 'Restore [S]ession for this directory' })
vim.keymap.set('n', '<leader>ql', function() persistence.load { last = true } end, { desc = 'Restore [L]ast session' })
vim.keymap.set('n', '<leader>qS', function() persistence.select() end, { desc = '[S]elect a session to restore' })
vim.keymap.set('n', '<leader>qd', function() persistence.stop() end, { desc = "[D]on't save the current session" })
