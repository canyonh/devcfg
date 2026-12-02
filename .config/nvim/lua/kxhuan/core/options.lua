-- disable the python3 and node providers - unused (no rplugins), silences checkhealth errors
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0

-- disable the perl provider - unused (no perl rplugins), silences checkhealth warnings
vim.g.loaded_perl_provider = 0

-- disable netrw early (before it loads) so nvim-tree can claim directory buffers
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

local opt = vim.opt

-- relative number
opt.relativenumber = true
opt.number = true

-- tab & indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true

opt.wrap = false

-- search settings
opt.ignorecase = true
opt.smartcase = true

opt.cursorline = true

-- turn on termguicolors for tokyonight colorscheme to work
opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"

-- backspace
opt.backspace = "indent,eol,start"

-- clipboard
opt.clipboard:append("unnamedplus")

-- split windows
opt.splitright = true
opt.splitbelow = true

-- faster response (gitsigns, diagnostics, CursorHold)
opt.updatetime = 250

-- better diffs: histogram algorithm + line-level matching (keeps the default linematch:40;
-- linematch:60 hangs 4-way mergetool diffs on large files)
opt.diffopt:append({ "algorithm:histogram", "indent-heuristic" })

-- diagnostics (virtual_text + sign icons consolidated here)
vim.diagnostic.config({
  virtual_text = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "\u{f00d}",
      [vim.diagnostic.severity.WARN] = "\u{f071}",
      [vim.diagnostic.severity.HINT] = "\u{f059}",
      [vim.diagnostic.severity.INFO] = "\u{f05a}",
    },
  },
})

-- Toggle expanded diagnostics (virtual_lines) for the current line
local diag_lines_on = false
vim.keymap.set('n', 'go', function()
  diag_lines_on = not diag_lines_on
  vim.diagnostic.config({
    virtual_text = true,
    virtual_lines = diag_lines_on and { current_line = true } or false,
  })
end, { desc = "Toggle expanded line diagnostics" })
