vim.g.mapleader = " "

local keymap = vim.keymap

keymap.set("i","jk","<ESC>")
keymap.set("n","<leader>e",":Neotree toggle<CR>")
keymap.set("n","<leader>ff",":Telescope find_files<CR>")
keymap.set("n","<leader>fg",":Telescope live_grep<CR>")
keymap.set("n","<leader>gg",":LazyGit<CR>")

vim.keymap.set("n","<leader>ai",":ChatGPT<CR>")
vim.keymap.set("n","<leader>tt",":ToggleTerm<CR>")
vim.keymap.set("n", "<leader>m", ":Mason<CR>", { desc = "Open Mason" })

-- Antigravity & AI Search
vim.keymap.set("n", "<leader>ac", "<cmd>AntigravityToggle<cr>", { desc = "Antigravity Chat" })
vim.keymap.set("n", "<leader>?", "<cmd>lua vim_genius()<cr>", { desc = "Vim Genius (AI Search)" })

-- Diagnostics (Errors)
vim.keymap.set("n", "gl", vim.diagnostic.open_float, { desc = "Show full error message" })
vim.keymap.set("n", "<leader>d", "<cmd>Telescope diagnostics bufnr=0<cr>", { desc = "Show file errors" })
vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous error" })
vim.keymap.set("n", "]d", vim.diagnostic.goto_next, { desc = "Next error" })
