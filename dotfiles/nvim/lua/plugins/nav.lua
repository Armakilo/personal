return{
    {
	"Sang-it/fluoride",
	config = function()
	    require("fluoride").setup()
	    vim.keymap.set("n", "<leader>cp", "<cmd>Fluoride<cr>", { desc = "Fluoride" })
	    vim.keymap.set("n", "<leader>cv", "<cmd>Fluoride vsplit<cr>", { desc = "Fluoride (vertical split)" })
	end,
    },

    {"retran/meow.yarn.nvim",
	dependencies = { "MunifTanjim/nui.nvim" },
	config = function()
	    require("meow.yarn").setup({
		-- Your custom configuration goes here
	    })
	    vim.keymap.set("n", "<leader>yS", "<Cmd>MeowYarn type super<CR>", { desc = "Yarn: Supertypes" })
	    vim.keymap.set("n", "<leader>ys", "<Cmd>MeowYarn type sub<CR>",   { desc = "Yarn: Subtypes" })
	    vim.keymap.set("n", "<leader>yC", "<Cmd>MeowYarn call callers<CR>", { desc = "Yarn: Callers" })
	    vim.keymap.set("n", "<leader>yc", "<Cmd>MeowYarn call callees<CR>", { desc = "Yarn: Callees" })
	    vim.keymap.set("n", "<leader>yl", "<Plug>(MeowYarnLast)",         { desc = "Yarn: Last Hierarchy" })
	end,
    },
    {
		"folke/flash.nvim",
		event = "VeryLazy",
		---@type Flash.Config
		opts = {},
		keys = {
			{ "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
			{ "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
			{ "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
			{ "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
			{ "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
		},
	},
}
