-- Auto-installs the external formatters used by conform.lua so the config is
-- reproducible on a fresh machine (Mason installs LSP servers, not these).
return {
  "WhoIsSethDaniel/mason-tool-installer.nvim",
  dependencies = { "mason-org/mason.nvim" },
  config = function()
    require("mason-tool-installer").setup({
      ensure_installed = {
        "prettierd",
        "stylua",
        "shfmt",
        "ruff",
      },
    })
  end,
}
