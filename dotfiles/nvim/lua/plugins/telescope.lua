return {
    'nvim-telescope/telescope.nvim', version = '*',
    dependencies = {
	'nvim-lua/plenary.nvim',
	-- optional but recommended
	{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
	"debugloop/telescope-undo.nvim",
    },
    config = function()
	local builtin = require('telescope.builtin')
	vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
	vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
	vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
	vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
	vim.keymap.set('n', '<leader>fk', builtin.keymaps, {desc = 'Telescope keymaps'})
	vim.keymap.set('n', '<leader>fs', builtin.lsp_document_symbols, {desc = 'Telescope symbols'})
	local actions = require("telescope.actions")
	require("telescope").setup({
	    defaults = {
		mappings = {
		    i = {
			["<esc>"] = actions.close
		    },
		},
	    },
	    load_extensions = {
		undo = {

		},
	    }
	})
	require("telescope").load_extension("undo")
	vim.keymap.set('n', '<leader>fu',"<cmd>Telescope undo<cr>", {desc = 'Telescope undo history'})
    end,

    }
