-- Completion engine (replaces nvim-cmp + cmp-buffer/cmp-path/cmp-nvim-lsp).
-- version = "*" tracks the latest release tag, which ships a prebuilt Rust
-- fuzzy matcher (avoids main-branch matcher version skew).
return {
  "saghen/blink.cmp",
  version = "*",
  event = "InsertEnter",
  opts = {
    -- Keymaps mirror the previous nvim-cmp setup:
    --   <Tab>/<S-Tab> or <C-j>/<C-k> select, <C-b>/<C-f> scroll docs,
    --   <C-Space> show, <C-e> hide, <CR> accept (fallback to newline).
    -- <C-j>/<C-k> only apply here in insert mode; vim-tmux-navigator maps
    -- them in normal mode, so there is no conflict.
    keymap = {
      preset = "none",
      ["<Tab>"] = { "select_next", "fallback" },
      ["<S-Tab>"] = { "select_prev", "fallback" },
      ["<C-j>"] = { "select_next", "fallback" },
      ["<C-k>"] = { "select_prev", "fallback" },
      ["<C-b>"] = { "scroll_documentation_up", "fallback" },
      ["<C-f>"] = { "scroll_documentation_down", "fallback" },
      ["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<C-e>"] = { "hide", "fallback" },
      ["<CR>"] = { "accept", "fallback" },
    },
    -- Do not preselect (matches nvim-cmp's "noselect" completeopt).
    completion = {
      list = {
        selection = { preselect = false, auto_insert = true },
      },
    },
    sources = {
      default = { "lsp", "path", "buffer" },
    },
  },
}
