return {
{
"folke/tokyonight.nvim",
priority = 1000,
config = function()
require("tokyonight").setup({
style="night",
transparent=true,
on_colors=function(c)
c.bg="#0a0a0a"
end
})
vim.cmd("colorscheme tokyonight")
end
}
}