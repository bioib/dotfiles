local status_ok, _ = pcall(require, "lspconfig")

if not status_ok then
  return print("Something went wrong while importing lspconfig")
end

require "foreynd.lsp.mason"
require("foreynd.lsp.handlers").setup()
