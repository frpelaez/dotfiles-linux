-- tokyonight
vim.pack.add { Gh 'folke/tokyonight.nvim' }
---@diagnostic disable-next-line: missing-fields
require('tokyonight').setup {
  styles = { comments = { italic = false, transparency = true } },
  -- vim.cmd.colorscheme 'tokyonight-night',
}

-- rose pine
vim.pack.add {
  Gh 'rose-pine/neovim',
}
require('rose-pine').setup {
  styles = {
    bold = true,
    italic = false,
    transparency = true,
  },
  highlight_groups = {
    Visual = { bg = 'overlay', fg = 'NONE' },
    VisualNOS = { bg = 'overlay' },
  },
}
-- vim.cmd.colorscheme 'rose-pine-moon'

-- custom noctalia
vim.cmd.colorscheme 'noctalia'
