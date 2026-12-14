return {
	-- the colorscheme should be available when starting Neovim

	{
		"Mofiqul/dracula.nvim",
		priority = 1000,
	},
	{
	"ellisonleao/gruvbox.nvim",
	enabled = true,
	name = "gruvbox",
	lazy = false, -- make sure we load this during startup if it is your main colorscheme
	priority = 1000, -- make sure to load this before all the other start plugins
	},
	{
	"oskarnurm/koda.nvim",
	name = "koda",
	enabled = true,
	lazy = false, -- make sure we load this during startup if it is your main colorscheme
	priority = 1000, -- make sure to load this before all the other start plugins
	config = function()
		require("koda").setup({ transparent = true })
	end,
	},
	{
	"nyoom-engineering/oxocarbon.nvim",
	name = "oxycarbon",
	build = true,
	priority = 1000,
	config = function ()
		vim.opt.background = "dark" -- set this to dark or light
	end
	},

	{
		'sainnhe/everforest',
		priority = 1000
	},

	{
	"rose-pine/neovim",
	name = "rose-pine",
	enabled = true,
	priority = 1000,
	},
	{
	"catppuccin/nvim",
	name = "catppuccin",
	enabled = true,
	priority = 1000, 
	},

	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		opts = {},
	},

	{
		'shaunsingh/nord.nvim',
		priority = 1000,
	},

	{
		"zaldih/themery.nvim",
		lazy = false,
		config = function()
		require("themery").setup({
			-- add the config here
			themes = {"default","koda", "oxocarbon", "rose-pine", "catppuccin-mocha", "gruvbox", "tokyonight-night", "tokyonight-storm", "dracula", "everforest"},
			livePreview = true,
		})

		end,
		vim.keymap.set('n', '<leader>th', '<cmd>Themery<cr>'),
	},
	--lualine stuff
	{
	"nvim-lualine/lualine.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	opts = {
		theme = 'auto',
	},
	},

}

