return {
  "nvim-tree/nvim-tree.lua",
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function()
    local nvimtree = require("nvim-tree")

    -- netrw is disabled early in core/options.lua

    -- Keep nvim-tree defaults, but free <C-k> for vim-tmux-navigator (move up)
    -- and relocate nvim-tree's "Info" popup to <leader>i.
    local function on_attach(bufnr)
      local api = require("nvim-tree.api")
      api.config.mappings.default_on_attach(bufnr)
      vim.keymap.del("n", "<C-k>", { buffer = bufnr })
      vim.keymap.set("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>",
        { buffer = bufnr, silent = true, desc = "Tmux navigate up" })
      vim.keymap.set("n", "<leader>i", api.node.show_info_popup,
        { buffer = bufnr, silent = true, desc = "nvim-tree: Info" })
    end

    nvimtree.setup({
      on_attach = on_attach,
      view = {
        width = 30,
        relativenumber = true,
      },
      renderer = {
        indent_markers = {
          enable = true,
        },
        icons = {
          glyphs = {
            folder = {
              arrow_closed = "", -- arrow when folder is closed
              arrow_open = "", -- arrow when folder is open
            },
          },
        },
      },
      actions = {
        open_file = {
          window_picker = {
            enable = false,
          },
        },
      },
      filters = {
        custom = { ".DS_Store" },
      },
      git = {
        ignore = false,
      },

    })
    local keymap = vim.keymap
    keymap.set("n", "<leader>ee", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle file explorer" })
    keymap.set("n", "<leader>ef", "<cmd>NvimTreeFindFileToggle<CR>", { desc = "Toggle file explorer on cursor" })
    keymap.set("n", "<leader>ec", "<cmd>NvimTreeCollapse<CR>", { desc = "Collapse file explorer" })
    keymap.set("n", "<leader>er", "<cmd>NvimTreeRefresh<CR>", { desc = "Refresh file explorer" })
  end
}

