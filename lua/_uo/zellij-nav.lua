vim.env.PATH = "/usr/local/bin:" .. vim.env.PATH

return {
  "swaits/zellij-nav.nvim",
  lazy = true,
  event = "VeryLazy",
  -- keys = {
  --   { "<c-h>", "<cmd>ZellijNavigateLeftTab<cr>", { silent = true, desc = "navigate left or tab" } },
  --   { "<c-j>", "<cmd>ZellijNavigateDown<cr>", { silent = true, desc = "navigate down" } },
  --   { "<c-k>", "<cmd>ZellijNavigateUp<cr>", { silent = true, desc = "navigate up" } },
  --   { "<c-l>", "<cmd>ZellijNavigateRightTab<cr>", { silent = true, desc = "navigate right or tab" } },
  -- },
  opts = {
    zellij_path = vim.fn.exepath "zellij" ~= "" and vim.fn.exepath "zellij" or "zellij",
  },
}
