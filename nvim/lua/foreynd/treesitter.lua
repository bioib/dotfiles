require('nvim-treesitter.configs').setup {
  ensure_installed = { "typescript", "javascript", "tsx" },
  highlight = { enable = true },
  indent = { enable = true },
}
