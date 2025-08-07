local mason_lsp_ok, mason_lsp = pcall(require, 'mason-lspconfig')

if not mason_lsp_ok then return print("Something wrong while importing mason-lspconfig") end

local settings = {
	ui = {
		border = "none",
		icons = {
			package_installed = "◍",
			package_pending = "◍",
			package_uninstalled = "◍",
		},
	},
	log_level = vim.log.levels.INFO,
	max_concurrent_installers = 4,
}

require("mason").setup(settings)
mason_lsp.setup({
	automatic_installation = true,
})

local lspconfig_status_ok, lspconfig = pcall(require, "lspconfig")
if not lspconfig_status_ok then
	return
end

local opts = {}
local servers = mason_lsp.get_installed_servers()

for _, server in pairs(servers) do
	opts = {
		on_attach = require("foreynd.lsp.handlers").on_attach,
		capabilities = require("foreynd.lsp.handlers").capabilities,
	}

	server = vim.split(server, "@")[1]

	local require_ok, conf_opts = pcall(require, "foreynd.lsp.settings." .. server)
	if require_ok then
		opts = vim.tbl_deep_extend("force", conf_opts, opts)
	end

	lspconfig[server].setup(opts)
end
