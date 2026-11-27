call plug#begin()

" List your plugins here
Plug 'preservim/nerdtree'
Plug 'folke/tokyonight.nvim'
Plug 'williamboman/mason.nvim'
Plug 'williamboman/mason-lspconfig.nvim'
Plug 'neovim/nvim-lspconfig'

Plug 'hrsh7th/nvim-cmp'
Plug 'hrsh7th/cmp-nvim-lsp'
Plug 'hrsh7th/cmp-buffer'
Plug 'hrsh7th/cmp-path'
Plug 'hrsh7th/cmp-cmdline'
Plug 'L3MON4D3/LuaSnip'
Plug 'saadparwaiz1/cmp_luasnip'

call plug#end()

" GENERAL CONFIG
set relativenumber
set shortmess=A
set shiftwidth=4

" NERDTREE
nnoremap <C-d> :NERDTreeToggle<CR>

" COLORSCHEMES 
colorscheme tokyonight-night

" LSP CONFIG
lua << EOF
require("mason").setup()
require("mason-lspconfig").setup()
local lspconfig = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

lspconfig.tailwindcss.setup({
  capabilities = capabilities,
})
lspconfig.html.setup{}
lspconfig.cssls.setup{}
lspconfig.ts_ls.setup{}
lspconfig.angularls.setup{}
lspconfig.volar.setup{}
lspconfig.html.setup{}
lspconfig.dockerls.setup{}
lspconfig.asm_lsp.setup{}
lspconfig.tailwindcss.setup{}
EOF

lua << EOF
local cmp = require('cmp')
cmp.setup({
  snippet = {
    expand = function(args)
      require('luasnip').lsp_expand(args.body)
    end,
  },
  mapping = cmp.mapping.preset.insert({
    ['<C-d>'] = cmp.mapping.scroll_docs(-4),
    ['<C-u>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  }, {
    { name = 'buffer' },
  })
})
EOF

lua << EOF
local capabilities = require('cmp_nvim_lsp').default_capabilities()

require('lspconfig').tailwindcss.setup({
  capabilities = capabilities,
})
EOF
