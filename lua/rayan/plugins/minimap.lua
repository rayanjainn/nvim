return {}

-- return {
--   "gorbit99/codewindow.nvim",
--   dependencies = {
--     "nvim-treesitter/nvim-treesitter",
--     "nvim-lua/plenary.nvim",
--     "nvim-tree/nvim-web-devicons",
--   },
--   cmd = "MinimapToggle",
--   config = function()
--     local codewindow = require("codewindow")
--     codewindow.setup({})
--     vim.api.nvim_create_user_command("MinimapToggle", function()
--       codewindow.toggle_minimap()
--     end, {})
--   end,
-- }