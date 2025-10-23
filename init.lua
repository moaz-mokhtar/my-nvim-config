vim.g.base46_cache = vim.fn.stdpath "data" .. "/base46/"
vim.g.mapleader = " "

-- BELOW USED TO MAKE NVIM lightweight:
-- set noemoji
-- set nocursorline
-- set lazyredraw
-- ------------------------------------

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  { import = "plugins" },
  { "KostkaBrukowa/definition-or-references.nvim" },
  {
    "petertriho/nvim-scrollbar",
    config = function()
      require("scrollbar").setup()
    end,
  },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "nvchad.autocmds"

vim.schedule(function()
  require "mappings"
end)

-- Plugins initiations
-- require "dropbar.api"

require("move").setup {}

-- local chat = require "CopilotChat"
-- chat.setup()

require("nvim-tree").setup {
  sync_root_with_cwd = true,
  respect_buf_cwd = true,
  update_focused_file = {
    enable = true,
    update_root = true,
  },
}

-- -- Automatically open NvimTree when starting Neovim with a directory
-- vim.api.nvim_create_autocmd("VimEnter", {
--   callback = function()
--     local first_arg = vim.fn.argv(0) -- Get the first argument (file or directory)
--     if vim.fn.isdirectory(first_arg) == 1 then
--       vim.cmd "NvimTreeOpen" -- Open NvimTree
--     end
--   end,
-- })

-- =================
-- # Outline plugins
require("outline").setup {}

require("aerial").setup {
  -- optionally use on_attach to set keymaps when aerial has attached to a buffer
  on_attach = function(bufnr)
    -- Jump forwards/backwards with '{' and '}'
    vim.keymap.set("n", "{", "<cmd>AerialPrev<CR>", { buffer = bufnr })
    vim.keymap.set("n", "}", "<cmd>AerialNext<CR>", { buffer = bufnr })
  end,
}
-- You probably also want to set a keymap to toggle aerial
vim.keymap.set("n", "<leader>oa", "<cmd>AerialToggle!<CR>")

-- =========================
-- WP plugins
local wp = require "wordpress"
local lspconfig = require "lspconfig"

-- setup intelephense for PHP, WordPress and WooCommerce development
lspconfig.intelephense.setup(wp.intelephense)
-- lspconfig.pyright.setup {}
lspconfig.pylsp.setup {
  settings = {
    pylsp = {
      plugins = {
        -- Enable code actions
        jedi_completion = { enabled = true },
        pylsp_code_actions = { enabled = true },
        rope_autoimport = { enabled = true },
      },
    },
  },
}

require("nvim-ts-autotag").setup {
  opts = {
    -- Defaults
    enable_close = true, -- Auto close tags
    enable_rename = true, -- Auto rename pairs of tags
    enable_close_on_slash = false, -- Auto close on trailing </
  },
  -- Also override individual filetype configs, these take priority.
  -- Empty by default, useful if one of the "opts" global settings
  -- doesn't work well in a specific filetype
  per_filetype = {
    ["html"] = {
      enable_close = false,
    },
  },
}

-- require("CopilotChat").setup {}

require("tailwind-tools").setup {}

require("noice").setup {
  lsp = {
    -- override markdown rendering so that **cmp** and other plugins use **Treesitter**
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
      ["vim.lsp.util.stylize_markdown"] = true,
      ["cmp.entry.get_documentation"] = true, -- requires hrsh7th/nvim-cmp
    },
  },
  -- you can enable a preset for easier configuration
  presets = {
    bottom_search = true, -- use a classic bottom cmdline for search
    command_palette = true, -- position the cmdline and popupmenu together
    long_message_to_split = true, -- long messages will be sent to a split
    inc_rename = false, -- enables an input dialog for inc-rename.nvim
    lsp_doc_border = false, -- add a border to hover docs and signature help
  },
}

-- require("toggleterm").setup {}

require("ufo").setup {
  provider_selector = function(bufnr, filetype, buftype)
    return { "treesitter", "indent" }
  end,
  foldlevel = 99,
}
vim.opt.foldlevel = 99

require("telescope").load_extension "git_file_history"

require("telescope").load_extension "ui-select"

require("fzf-lua").setup {}

require("treesitter-context").setup {}

local cmp = require "cmp"
cmp.setup {
  mapping = {
    ["<Tab>"] = cmp.mapping.select_next_item(),
    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
    ["<CR>"] = cmp.mapping.confirm { select = true }, -- Confirm selection
  },
  sources = cmp.config.sources {
    { name = "render-markdown" },
    { name = "nvim_lsp" },
    { name = "buffer" },
    { name = "path" },
    { name = "copilot", group_index = 2 },
  },
}

require("actions-preview").setup {}

require("telescope").load_extension "prosession"

require("nvim-eslint").setup {}

lspconfig.jsonls.setup {}

require("cheatsheet").setup {}

require("diffview").setup()

require("gitsigns").setup()

require("renamer").setup {}

require("inc_rename").setup {}

require("mcphub").setup()

require("smear_cursor").setup()

require("neoscroll").setup()

require("scrollbar").setup()

require("ts-error-translator").setup()
