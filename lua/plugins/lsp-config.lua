return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = { "lua_ls", "clangd", "biome" },
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		config = function()
			local lspconfig = require("lspconfig")

			-- Create an "on_attach" function to set LSP-specific keymaps
			local on_attach = function(_, bufnr)
				local opts = { buffer = bufnr, silent = true, noremap = true }

				-- LSP actions
				vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
				vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
				vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
				vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
				vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
				vim.keymap.set("n", "rn", vim.lsp.buf.rename, opts)
				vim.keymap.set("n", "ca", vim.lsp.buf.code_action, opts)

				-- Diagnostics
				vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
				vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
				vim.keymap.set("n", "e", vim.diagnostic.open_float, opts)
				vim.keymap.set("n", "q", vim.diagnostic.setloclist, opts)

				-- Formatting
				vim.keymap.set("n", "[f", function()
					vim.lsp.buf.format({ async = true })
				end, opts)
			end

			-- Setup servers
			local servers = { "lua_ls", "clangd", "biome" }
			for _, server in ipairs(servers) do
				lspconfig[server].setup({
					on_attach = on_attach,
				})
			end
		end,
	},
}
