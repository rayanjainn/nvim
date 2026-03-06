return {
  "xiyaowong/transparent.nvim",
  config = function()
    require("transparent").setup({
      extra_groups = {
        -- Neo-tree
        "NeoTreeNormal",
        "NeoTreeNormalNC",
        "NeoTreeVertSplit",
        "NeoTreeWinSeparator",
        "NeoTreeEndOfBuffer",
        -- Telescope
        "TelescopeNormal",
        "TelescopeBorder",
        "TelescopePromptBorder",
        "TelescopePromptNormal",
        "TelescopeResultsNormal",
        "TelescopePreviewNormal",
        -- Floating windows
        "NormalFloat",
        "FloatBorder",
      },
      exclude_groups = {},
    })
    vim.cmd("TransparentEnable")
  end,
}
   