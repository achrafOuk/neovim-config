return {
	'akinsho/bufferline.nvim',
	version = "*",
	dependencies = 'nvim-tree/nvim-web-devicons',
	config = function()
	require('bufferline').setup({
        options = {
          -- Configure bufferline options here
          numbers = "none", -- or "ordinal" or "buffer_id" or "both"
          close_command = "bdelete! %d",       -- can be a string | function, see "Mouse actions"
          right_mouse_command = "bdelete! %d", -- can be a string | function, see "Mouse actions"
          left_mouse_command = "buffer %d",    -- can be a string | function, see "Mouse actions"
          middle_mouse_command = nil,          -- can be a string | function, see "Mouse actions"
          -- More options...
        }
      })
    local opts = { noremap = true, silent = true }
    vim.keymap.set('n', 'gt', ':BufferLineCycleNext<CR>', opts)
    vim.keymap.set('n', 'GT', ':BufferLineCyclePrev<CR>', opts)
    vim.keymap.set('n', 'g1', ':BufferLineGoToBuffer 1<CR>', opts)
    vim.keymap.set('n', 'g2', ':BufferLineGoToBuffer 2<CR>', opts)
    vim.keymap.set('n', 'g3', ':BufferLineGoToBuffer 3<CR>', opts)
    vim.keymap.set('n', 'g4', ':BufferLineGoToBuffer 4<CR>', opts)
    vim.keymap.set('n', 'g5', ':BufferLineGoToBuffer 5<CR>', opts)
    vim.keymap.set('n', 'g6', ':BufferLineGoToBuffer 6<CR>', opts)
    vim.keymap.set('n', 'g7', ':BufferLineGoToBuffer 7<CR>', opts)
    vim.keymap.set('n', 'g8', ':BufferLineGoToBuffer 8<CR>', opts)
    vim.keymap.set('n', 'g9', ':BufferLineGoToBuffer 9<CR>', opts)
	end
}
