-- You can add your own plugins here or in other files in this directory!
--  I promise not to create any merge conflicts in this directory :)
--
-- See the kickstart.nvim README for more information
return {
  -- Format text as JSON
  vim.api.nvim_create_user_command('FormatJson', function()
    vim.api.nvim_command '%!jq'
  end, {}),
}
