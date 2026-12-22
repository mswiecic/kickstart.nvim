-- A view of just the changed files, in the spirit of IntelliJ's Local Changes.

-- Fuzzy list of changed files with a diff preview
vim.keymap.set('n', '<leader>gs', '<Cmd>Telescope git_status<CR>', { desc = 'Git [S]tatus: changed files with a diff preview' })

-- Side panel listing the changed files as a tree
vim.keymap.set('n', '<leader>gt', '<Cmd>Neotree git_status toggle<CR>', { desc = 'Git changes in a [T]ree panel' })
