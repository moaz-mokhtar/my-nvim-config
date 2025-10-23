return {
  "olimorris/codecompanion.nvim",
  config = true,
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  -- display = {
  --   action_palette = {
  --     width = 95,
  --     height = 10,
  --     prompt = "Prompt ", -- Prompt used for interactive LLM calls
  --     provider = "default", -- default|telescope|mini_pick
  --     opts = {
  --       show_default_actions = true, -- Show the default actions in the action palette?
  --       show_default_prompt_library = true, -- Show the default prompt library in the action palette?
  --     },
  --   },
  -- },
  strategies = {
    chat = {
      adapter = "openai",
    },
    inline = {
      -- adapter = "copilot",
      layout = "buffer",
      keymaps = {
        accept_change = {
          modes = { n = "ga" },
          description = "Accept the suggested change",
        },
        reject_change = {
          modes = { n = "gr" },
          description = "Reject the suggested change",
        },
      },
    },
  },
}
