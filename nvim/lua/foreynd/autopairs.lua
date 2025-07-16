local pairs_ok, pairs = pcall(require, 'nvim-autopairs')

if not pairs_ok then return end

pairs.setup()
