vim.pack.add({
  { src = 'https://github.com/saghen/blink.lib' },
  { src = 'https://github.com/Saghen/blink.cmp' }
})

local cmp = require('blink.cmp')

cmp.build():pwait()

cmp.setup({
  keymap = {
    ['<C-a>'] = {
      'accept'
    }
  },

  appearance = {
    nerd_font_variant = 'mono'
  },

  completion = {
    documentation = { auto_show = false },
    ghost_text = {
      enabled = false,
    },
  },

  sources = {
    default = { 'lsp', 'path', 'snippets', 'buffer' },
  },

  fuzzy = {
    implementation = "prefer_rust_with_warning"
  }
})
