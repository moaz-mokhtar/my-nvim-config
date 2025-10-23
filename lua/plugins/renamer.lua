-- vim.api.nvim_set_keymap('i', '<F2>', '<cmd>lua require("renamer").rename()<cr>', { noremap = true, silent = true })
-- vim.api.nvim_set_keymap('n', '<leader>rn', '<cmd>lua require("renamer").rename()<cr>', { noremap = true, silent = true })
-- vim.api.nvim_set_keymap('v', '<leader>rn', '<cmd>lua require("renamer").rename()<cr>', { noremap = true, silent = true })

return {
  {
    "filipdutescu/renamer.nvim",
    config = function()
      -- vim.keymap.set("n", "<leader>rr", '<cmd>lua require("renamer").rename()<cr>', { noremap = true, silent = true })
      -- vim.keymap.set("v", "<leader>rr", '<cmd>lua require("renamer").rename()<cr>', { noremap = true, silent = true })
    end,
    branch = "master",
    dependencies = { "nvim-lua/plenary.nvim" },
  },
  {
    "MagicDuck/grug-far.nvim",
    -- Note (lazy loading): grug-far.lua defers all it's requires so it's lazy by default
    -- additional lazy config to defer loading is not really needed...
    config = function()
      -- optional setup call to override plugin options
      -- alternatively you can set options with vim.g.grug_far = { ... }
      require("grug-far").setup {
        -- options, see Configuration section below
        -- there are no required options atm
      }
    end,
  },
}
