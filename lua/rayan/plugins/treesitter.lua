return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  lazy = false,

  config = function()
    local ts = require("nvim-treesitter")

    -- New API: setup is mostly for install_dir in this version
    ts.setup({
      install_dir = vim.fs.joinpath(vim.fn.stdpath('data'), 'site'),
    })

    -- Explicitly install the languages you want
    ts.install({
      "lua",
      "vim",
      "vimdoc",
      "bash",
      "regex",
      "markdown",
      "markdown_inline",
      "javascript",
      "typescript",
      "python",
      "tsx",
      "query",
    })

    -- In the new rewrite, you enable highlighting via Neovim's built-in API
    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        -- Only start if we have a parser for this language
        local lang = vim.treesitter.language.get_lang(vim.bo.filetype)
        if lang then
          pcall(vim.treesitter.start)
        end
      end,
    })

    -- Experimental indentation
    vim.api.nvim_create_autocmd("FileType", {
      callback = function()
        local lang = vim.treesitter.language.get_lang(vim.bo.filetype)
        if lang then
          vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}


