return { 'nvim-treesitter/nvim-treesitter',
	build = ':TSUpdate',
	fonfig = function()
	local config = require("nvim-treesitter.configs")
	config.setup({
		ensure_installed = { "c", "lua" },
		hightlight = { enable = true },
		indent = { enable = true },
	})
	end
}
