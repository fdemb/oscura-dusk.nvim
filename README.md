# Oscura Dusk for Neovim

A Lua port of the [Oscura Dusk](https://github.com/nicovece/oscura-vscode) VS Code color scheme for Neovim.

## Installation

### [lazy.nvim](https://github.com/folke/lazy.nvim)

```lua
{
  "fdemb/oscura-dusk.nvim",
  lazy = false,
  priority = 1000,
  end,
}
```

Then somewhere in your lua config:

```lua
vim.cmd("colorscheme oscura-dusk")
```

### vim.pack (Neovim 0.12+)

```lua
vim.pack.add("https://github.com/fdemb/oscura-dusk.nvim")
```

Then somewhere later in your lua config:

```lua
vim.cmd("colorscheme oscura-dusk")
```

## Configuration

Call `setup()` **before** `:colorscheme oscura-dusk`.

```lua
require("oscura-dusk").setup({
  -- 0: no transparency, 1: sidebars/floats, 2: full
  transparent_background_level = 0,
  dim_inactive_windows = false,
  disable_italic_comments = false,
  italics = true,
  -- "coloured" or "grey"
  diagnostic_virtual_text = "grey",
  -- "none" or "dimmed"
  inlay_hints_background = "dimmed",
  show_eob = true,

  on_highlights = function(hl, palette)
    -- override any highlight group here
  end,

  colours_override = function(palette)
    -- override any palette colour here
  end,
})
```

## Supported Plugins

- Treesitter
- LSP semantic tokens
- nvim-cmp / blink.cmp
- Telescope
- NvimTree / Neo-tree
- Gitsigns
- Indent Blankline
- Which-key
- Lazy.nvim
- Mason
- Noice
- nvim-notify
- Trouble
- Mini.nvim
- Flash.nvim
- Illuminate
- Treesitter Context
- Bufferline
- Dashboard / Alpha
- Navic / Breadcrumbs
- Fidget
- Aerial
- Snacks.nvim

