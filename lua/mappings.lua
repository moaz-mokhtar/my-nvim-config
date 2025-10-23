require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")
map("n", "<C-p>", "<cmd>Telescope find_files<CR>", { desc = "telescope find files" })
map("n", "<A-p>", "<cmd>Telescope live_grep<CR>", { desc = "telescope live grep (find in all files)" })
-- map for Telescope keymaps
map("n", "<leader>km", "<cmd>Telescope keymaps<CR>", { desc = "telescope keymaps" })
-- map for NvChad keymaps
map("n", "<leader>kc", "<cmd>NvCheatsheet<CR>", { desc = "nvchad cheatsheet" })

-- mappings for workspaces natecraddock/workspaces.nvim
map("n", "<C-q>o", "<cmd>WorkspacesOpen<CR>", { desc = "workspaces open" })
map("n", "<C-q>r", "<cmd>WorkspacesRemove<CR>", { desc = "workspaces remove" })
map("n", "<C-q>l", "<cmd>WorkspacesList<CR>", { desc = "workspaces list" })
map("n", "<C-q>a", "<cmd>WorkspacesAdd<CR>", { desc = "workspaces add" })

-- =====================
-- mapings for move.nvim
local opts = { noremap = true, silent = true }
-- Normal-mode commands
map("n", "<A-j>", ":MoveLine(1)<CR>", opts)
map("n", "<A-k>", ":MoveLine(-1)<CR>", opts)
map("n", "<A-h>", ":MoveHChar(-1)<CR>", opts)
map("n", "<A-l>", ":MoveHChar(1)<CR>", opts)
map("n", "<leader>wf", ":MoveWord(1)<CR>", opts)
map("n", "<leader>wb", ":MoveWord(-1)<CR>", opts)

-- Visual-mode commands
map("v", "<A-j>", ":MoveBlock(1)<CR>", opts)
map("v", "<A-k>", ":MoveBlock(-1)<CR>", opts)
map("v", "<A-h>", ":MoveHBlock(-1)<CR>", opts)
map("v", "<A-l>", ":MoveHBlock(1)<CR>", opts)

-- ====================
-- mappings for copilot
-- map("n", "<leader>ccq", function()
--   local input = vim.fn.input "quick chat: "
--   if input ~= "" then
--     require("CopilotChat").ask(input, { selection = require("CopilotChat.select").buffer })
--   end
-- end, {
--   desc = "CopilotChat - quick chat",
-- })
--
-- map("v", "<leader>ccq", function()
--   local input = vim.fn.input "quick chat: "
--   if input ~= "" then
--     require("CopilotChat").ask(input, { selection = require("CopilotChat.select").buffer })
--   end
-- end, {
--   desc = "CopilotChat - quick chat",
-- })

map("n", "<leader>cct", function()
  require("CopilotChat").toggle()
end, {
  desc = "CopilotChat - toggle",
})

map("v", "<leader>cct", function()
  require("CopilotChat").toggle()
end, {
  desc = "CopilotChat - toggle",
})

-- mappings for vim-prosession
vim.keymap.set("n", "<Leader>fp", "<cmd>Telescope prosession<CR>")

-- Toggle terminal
map("n", "<leader>tt", ":ToggleTerm<CR>", { desc = "Toggle terminal", silent = true, noremap = true })

-- -- mappings for CodeCompanion
-- map("n", "<leader>ccp", ":CodeCompanion<CR>", { desc = "CodeCompanion prompt", silent = true, noremap = true })
-- map(
--   "v",
--   "<leader>ccp",
--   ":'<,'>CodeCompanion<CR>",
--   { desc = "CodeCompanion prompt for selection (visual mode)", silent = true, noremap = true }
-- )
-- map(
--   "n",
--   "<leader>cci",
--   ":'<,'>CodeCompanion<CR>",
--   { desc = "CodeCompanion prompt for selection (normal mode)", silent = true, noremap = true }
-- )
-- map("n", "<leader>ccc", ":CodeCompanionChat<CR>", { desc = "CodeCompanion chat", silent = true, noremap = true })
-- map("n", "<leader>cca", ":CodeCompanionAction<CR>", { desc = "CodeCompanion action", silent = true, noremap = true })

-- Mappings for :term
map("n", "<leader>st", function()
  vim.cmd.vnew()
  vim.cmd.term()
  vim.cmd.wincmd "J"
  vim.api.nvim_win_set_height(0, 5)
end, {
  desc = "New vertical terminal",
})

vim.keymap.del("n", "<leader>h")
vim.keymap.del("n", "<leader>v")

vim.keymap.set(
  "n",
  "<leader>fB",
  require("fzf-lua").git_bcommits,
  { noremap = true, silent = true, desc = "Git FZF (B)commits" }
)

-- -- PLUGIN: definition-or-references
vim.keymap.set("n", "gd", require("definition-or-references").definition_or_references, { silent = true })
vim.keymap.set("n", "<C-LeftMouse>", function()
  -- Simulate click to place cursor on correct position
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<LeftMouse>", false, false, true), "in", false)

  -- defer to let nvim refresh to get correct position
  vim.defer_fn(function()
    require("definition-or-references").definition_or_references()
  end, 0)
end)

vim.keymap.set("n", "]t", function()
  require("todo-comments").jump_next()
end, { desc = "Next todo comment" })

vim.keymap.set("n", "[t", function()
  require("todo-comments").jump_prev()
end, { desc = "Previous todo comment" })

-- You can also specify a list of valid jump keywords

vim.keymap.set("n", "]t", function()
  require("todo-comments").jump_next { keywords = { "ERROR", "WARNING" } }
end, { desc = "Next error/warning todo comment" })
