local mason_lsp_ok, mason_lsp = pcall(require, "mason-lspconfig")
local mason_ok, mason = pcall(require, "mason")
local lspconfig_ok, lspconfig = pcall(require, "lspconfig")

mason.setup()
mason_lsp.setup()

-- Setup tsserver for TypeScript
-- lspconfig.ts_ls.setup {
--   on_attach = function(client, bufnr)
--     -- Optional: Disable tsserver's formatting (we'll use null-ls)
--     -- client.server_capabilities.documentFormattingProvider = false
--     -- Keybindings for LSP
--     local bufopts = { noremap=true, silent=true, buffer=bufnr }
--     vim.keymap.set('n', 'gd', vim.lsp.buf.definition, bufopts)
--     vim.keymap.set('n', 'gr', vim.lsp.buf.references, bufopts)
--     vim.keymap.set('n', 'K', vim.lsp.buf.hover, bufopts)
--     vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, bufopts)
--     vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, bufopts)
--   end,
--   filetypes = { "typescript", "typescriptreact", "javascript", "javascriptreact" },
--   settings = {
--     typescript = {
--       inlayHints = {
--         includeInlayParameterNameHints = "all",
--         includeInlayParameterNameHintsWhenArgumentMatchesName = true,
--         includeInlayFunctionParameterTypeHints = true,
--         includeInlayVariableTypeHints = true,
--         includeInlayPropertyDeclarationTypeHints = true,
--         includeInlayFunctionLikeReturnTypeHints = true,
--         includeInlayEnumMemberValueHints = true,
--       },
--     },
--   },
-- }
