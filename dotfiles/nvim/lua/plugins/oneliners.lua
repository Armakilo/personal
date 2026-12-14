return{
    { --copying to clipboard
	'ojroques/vim-oscyank'	
    },
    { --Git plugin
	'tpope/vim-fugitive',
    },
    { --CSS colours
	'brenoprata10/nvim-highlight-colors',
	config = function()
	    require('nvim-highlight-colors').setup({})
	end
    },

    { --auto-close brackets
	'm4xshen/autoclose.nvim',
	config = function()
	    require("autoclose").setup({
		options = {
		    disabled_filetypes = {'text', 'markdown'},
		    disable_when_touch = true,
		},
	    })
	end
    },
    -- lazy.nvim
    {
	'nemanjamalesija/smart-paste.nvim',
	event = 'VeryLazy',
	config = true,
    },
    -- add this to your lua/plugins.lua, lua/plugins/init.lua,  or the file you keep your other plugins:
    {
		'numToStr/Comment.nvim',
		opts = {
			-- add any options here
		}
	},

	{
		"karb94/neoscroll.nvim",
		opts = {},
	},

}
