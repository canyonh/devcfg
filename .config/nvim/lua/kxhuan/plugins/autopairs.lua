return {
  "windwp/nvim-autopairs",
  event = { "InsertEnter" },
  config = function()
    -- import nvim-autopairs
    local autopairs = require("nvim-autopairs")

    -- configure autopairs
    -- Note: no cmp bridge needed -- blink.cmp handles bracket completion natively.
    autopairs.setup({
      check_ts = true, -- enable treesitter
      ts_config = {
        lua = { "string" }, -- don't add pairs in a lua string tree sitter nodes
        javascript = { "template_string" }, -- don't add pairs in javascript templateOstring treesitter nodes
        java = false, -- don't check treesitter on java
      },
    })
  end,
}
