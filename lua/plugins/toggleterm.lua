return {
	'akinsho/toggleterm.nvim',
	version = "*",
	config = function()
		require("toggleterm").setup({
			open_mapping = "<C-k>",
			insert_mappings = true, -- whether or not the open mapping applies in insert mode
			shade_terminals = false,
			direction = 'float', --
			auto_scroll = true, -- automatically scroll to the bottom on terminal output
		})
	end
}
