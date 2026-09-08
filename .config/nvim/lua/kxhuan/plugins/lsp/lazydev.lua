-- Loads Neovim's Lua API into lua_ls on demand (replaces the manual
-- workspace.library = runtime-files hack in lspconfig.lua).
return {
  "folke/lazydev.nvim",
  ft = "lua",
  opts = {},
}
