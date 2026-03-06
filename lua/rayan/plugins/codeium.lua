return {
  "Exafunction/codeium.vim",
  lazy = false,

  config = function()

    -- Ensure Esc ALWAYS exits insert mode
    vim.keymap.set("i", "<Esc>", "<Esc>", { noremap = true })

    -- Smart Tab: Accept AI only if suggestion exists
    vim.keymap.set("i", "<Tab>", function()
      if vim.fn.exists("*codeium#Accept") == 1 then
        local accepted = vim.fn["codeium#Accept"]()
        if accepted ~= "" then
          return accepted
        end
      end
      return "<Tab>"
    end, { expr = true, silent = true })

    -- Shift+Tab: Force accept AI
    vim.keymap.set("i", "<S-Tab>", function()
      if vim.fn.exists("*codeium#Accept") == 1 then
        local accepted = vim.fn["codeium#Accept"]()
        if accepted ~= "" then
          return accepted
        end
      end
      return "<S-Tab>"
    end, { expr = true, silent = true })

    -- Cycle AI suggestions
    vim.keymap.set("i", "<C-]>", function()
      if vim.fn.exists("*codeium#CycleCompletions") == 1 then
        return vim.fn
      end
      return ""
    end, { expr = true })

    vim.keymap.set("i", "<C-[>", function()
      if vim.fn.exists("*codeium#CycleCompletions") == 1 then
        return vim.fn["codeium#CycleCompletions"](-1)
      end
      return ""
    end, { expr = true })

  end,
}
