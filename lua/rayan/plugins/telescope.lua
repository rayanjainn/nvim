return {
  "nvim-telescope/telescope.nvim",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local pickers = require("telescope.pickers")
    local finders = require("telescope.finders")
    local conf = require("telescope.config").values
    local actions = require("telescope.actions")
    local action_state = require("telescope.actions.state")

    -- Deep Knowledge Base for "Vim Genius"
    local genius_data = {
      -- Error & Diagnostics (User requested)
      { desc = "Show all errors/diagnostics in file", cmd = "Telescope diagnostics bufnr=0", key = "<leader>d" },
      { desc = "Show errors in entire workspace", cmd = "Telescope diagnostics", key = "<leader>D" },
      { desc = "Show full error message under cursor", cmd = "lua vim.diagnostic.open_float()", key = "gl" },
      { desc = "Go to next error", cmd = "lua vim.diagnostic.goto_next()", key = "]d" },
      { desc = "Go to previous error", cmd = "lua vim.diagnostic.goto_prev()", key = "[d" },
      
      -- Antigravity integration (User requested)
      { desc = "Open Antigravity AI Chat (Agent)", cmd = "AntigravityToggle", key = "<leader>ac" },
      
      -- Search & Navigation
      { desc = "Find files by name (Fuzzy)", cmd = "Telescope find_files", key = "<leader>ff" },
      { desc = "Search text inside files (Grep)", cmd = "Telescope live_grep", key = "<leader>fg" },
      { desc = "Search open buffers/tabs", cmd = "Telescope buffers", key = "<leader>fb" },
      { desc = "Browser file tree explorer", cmd = "Neotree toggle", key = "<leader>e" },
      
      -- Code actions & LSP
      { desc = "LSP Code Actions (Quick fix)", cmd = "lua vim.lsp.buf.code_action()", key = "<leader>ca" },
      { desc = "Rename symbol (LSP)", cmd = "lua vim.lsp.buf.rename()", key = "<leader>rn" },
      { desc = "Go to definition", cmd = "Telescope lsp_definitions", key = "gd" },
      
      -- Version Control
      { desc = "Open LazyGit interface", cmd = "LazyGit", key = "<leader>gg" },
      { desc = "Git status (Telescope)", cmd = "Telescope git_status", key = "<leader>gs" },
      
      -- UI & Plugins
      { desc = "Manage Plugins (Lazy)", cmd = "Lazy", key = ":Lazy" },
      { desc = "Manage Mason (LSP/Formatters)", cmd = "Mason", key = "<leader>m" },
      { desc = "Change Colorscheme", cmd = "Telescope colorscheme", key = "" },
    }

    _G.vim_genius = function()
      pickers.new({}, {
        prompt_title = "Vim Genius: Ask anything (e.g. 'show error' or 'chat')",
        finder = finders.new_table({
          results = genius_data,
          entry_maker = function(entry)
            return {
              value = entry,
              display = string.format("%-40s │ %s", entry.desc, entry.key ~= "" and entry.key or entry.cmd),
              ordinal = entry.desc .. " " .. entry.cmd,
            }
          end,
        }),
        sorter = conf.generic_sorter({}),
        attach_mappings = function(prompt_bufnr, map)
          actions.select_default:replace(function()
            actions.close(prompt_bufnr)
            local selection = action_state.get_selected_entry()
            if selection and selection.value.cmd then
              if selection.value.cmd:match("^lua ") then
                loadstring(selection.value.cmd:gsub("^lua ", ""))()
              else
                vim.cmd(selection.value.cmd)
              end
            end
          end)
          return true
        end,
      }):find()
    end

    vim.keymap.set("n", "<leader>?", "<cmd>lua vim_genius()<cr>", { desc = "Vim Genius (Ask English)" })
  end
}