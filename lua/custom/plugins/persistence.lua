-- Session management: restores the open buffers and the window layout per directory.
-- The session is saved automatically on exit; these keymaps restore it.
vim.pack.add { 'https://github.com/folke/persistence.nvim' }

require('persistence').setup()

local persistence = require 'persistence'

vim.keymap.set('n', '<leader>qs', function() persistence.load() end, { desc = 'Restore [S]ession for this directory' })
vim.keymap.set('n', '<leader>ql', function() persistence.load { last = true } end, { desc = 'Restore [L]ast session' })
vim.keymap.set('n', '<leader>qS', function() persistence.select() end, { desc = '[S]elect a session to restore' })
vim.keymap.set('n', '<leader>qd', function() persistence.stop() end, { desc = "[D]on't save the current session" })

-- Neo-tree names its buffer `neo-tree filesystem [1]`. With `buffers` in
-- 'sessionoptions' the session saves that buffer, so restoring it recreates the
-- name and the next neo-tree run dies with `E95: Buffer with this name already
-- exists`. Drop those buffers before the session is written.
vim.api.nvim_create_autocmd('User', {
  pattern = 'PersistenceSavePre',
  group = vim.api.nvim_create_augroup('persistence-drop-neo-tree', { clear = true }),
  callback = function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.bo[buf].filetype == 'neo-tree' then pcall(vim.api.nvim_buf_delete, buf, { force = true }) end
    end
  end,
})
