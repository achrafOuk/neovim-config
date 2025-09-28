return {
  "hrsh7th/nvim-cmp",
  dependencies = {
    'hrsh7th/cmp-buffer',
    'hrsh7th/cmp-nvim-lsp',
    'hrsh7th/cmp-path',
    'hrsh7th/cmp-cmdline',
  },
  config = function()
    local cmp = require('cmp')
     local cmp_mappings = {
      ['<Down>'] = cmp.mapping.select_next_item({ behavior = cmp.SelectBehavior.Insert }),
      ['<Up>'] = cmp.mapping.select_prev_item({ behavior = cmp.SelectBehavior.Insert }),
      ['<PageDown>'] = cmp.mapping.scroll_docs(-4),
      ['<PageUp>'] = cmp.mapping.scroll_docs(4),
      ['<C-Space>'] = cmp.mapping.complete(),
      ['<C-e>'] = cmp.mapping.close(),
      ['<CR>'] = cmp.mapping.confirm({ select = true }),
    }
    cmp.setup({
      mapping = cmp_mappings,
      sources = {
        { name = 'nvim_lsp' },
        { name = 'buffer' },
        { name = 'path' },
      },
    })
    -- Setup buffer source for `/` command
    cmp.setup.cmdline('/', {
      sources = {
        { name = 'buffer' }
      }
    })
    -- Setup cmdline and path sources for `:` command
    cmp.setup.cmdline(':', {
      mapping = cmp_mappings,
      sources = cmp.config.sources({
        { name = 'path' }
      }, {
        { name = 'cmdline' }
      })
    })
  end
}

