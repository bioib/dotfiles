vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
  -- Packer manages itself
  use 'wbthomason/packer.nvim'

  -- Plugins for TypeScript development
  use 'neovim/nvim-lspconfig' -- LSP support
  use 'hrsh7th/nvim-cmp'     -- Autocompletion
  use 'hrsh7th/cmp-nvim-lsp' -- LSP source for nvim-cmp
  use 'hrsh7th/cmp-buffer'   -- Buffer completions
  use 'hrsh7th/cmp-path'     -- Path completions
  use 'hrsh7th/cmp-cmdline'     -- Path completions
  use 'L3MON4D3/LuaSnip'     -- Snippet engine
  use 'saadparwaiz1/cmp_luasnip' -- Snippet completions
  use 'nvim-treesitter/nvim-treesitter' -- Syntax highlighting
  use 'nvim-lua/plenary.nvim' -- Dependency for many plugins
  use 'nvim-telescope/telescope.nvim' -- Fuzzy finder
  use 'windwp/nvim-autopairs' -- Auto-close brackets
  use 'folke/tokyonight.nvim' -- Theme (optional)
  use 'mason-org/mason.nvim'
  use 'mason-org/mason-lspconfig.nvim'
  use {
    'goolord/alpha-nvim',
    config = function ()
        require'alpha'.setup(require'alpha.themes.dashboard'.config)
    end
  }
  use 'nvim-lualine/lualine.nvim'

  -- Automatically install plugins on first run
  -- require('packer').sync()
end)
