return {
  "aznhe21/actions-preview.nvim",
  config = function()
    vim.keymap.set(
      { "v", "n" },
      "gp",
      require("actions-preview").code_actions,
      { desc = "Code actions", noremap = true, silent = true }
    )
  end,
}
