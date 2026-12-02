-- Popup that shows available keybindings as you type a prefix (e.g. <leader>).
return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-mini/mini.icons" },
  opts = {},
}
