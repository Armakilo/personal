local servers = {


    "lua_ls",
    "clangd",
    "superhtml",
    "pyright",

}

return {
    {
	"neovim/nvim-lspconfig",
	config = function()
	    vim.opt.completeopt = { "menuone", "noselect", "popup" }

	    -- --Config needed for native lsp
	    --    vim.api.nvim_create_autocmd("LspAttach", {
	    --        callback = function(args)
	    --          local client = vim.lsp.get_client_by_id(args.data.client_id)
	    --          if not client then
	    --            return
	    --          end
	    --          vim.lsp.completion.enable(true, client.id, args.buf, {
	    --            autotrigger = true,
	    --            convert = function(item)
	    --              return { abbr = item.label:gsub("%b()", "") }
	    --            end,
	    --          })
	    --          vim.keymap.set(
	    --            "i",
	    --            "<C-space>",
	    --            vim.lsp.completion.get,
	    --            { buffer = bufnr, desc = "trigger autocompletion" }
	    --          )
	    --        end,
	    --      })

	    vim.lsp.enable(servers)
	    vim.diagnostic.config({
		virtual_text = {
		    --source = "always",
		    severity = vim.diagnostic.severity.ERROR,
		    
		},
		float = {
		    source = "always",

		}
	    })
	    vim.o.updatetime = 250
	    vim.cmd [[autocmd CursorHold * lua vim.diagnostic.open_float(nil, {focusable=false, scope='cursor', close_events={'BufLeave','CursorMoved','InsertEnter','FocusLost'}})]]

	end,
    },

    {
	"mason-org/mason.nvim",
	config = function()
	    require("mason").setup()
	end,
    },

    {
	"mason-org/mason-lspconfig.nvim",
	config = function()
	    require("mason-lspconfig").setup()
	end,
    },

    {
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	config = function()
	    require("mason-tool-installer").setup({
		ensure_installed = servers,
	    })
	end,
    },
    {
	'saghen/blink.cmp',
	-- optional: provides snippets for the snippet source
	dependencies = { 'rafamadriz/friendly-snippets' },

	-- use a release tag to download pre-built binaries
	version = '1.*',
	-- AND/OR build from source
	-- build = 'cargo build --release',
	-- If you use nix, you can build from source with:
	-- build = 'nix run .#build-plugin',

	---@module 'blink.cmp'
	---@type blink.cmp.Config
	opts = {
	    -- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
	    -- 'super-tab' for mappings similar to vscode (tab to accept)
	    -- 'enter' for enter to accept
	    -- 'none' for no mappings
	    --
	    -- All presets have the following mappings:
	    -- C-space: Open menu or open docs if already open
	    -- C-n/C-p or Up/Down: Select next/previous item
	    -- C-e: Hide menu
	    -- C-k: Toggle signature help (if signature.enabled = true)
	    --
	    -- See :h blink-cmp-config-keymap for defining your own keymap
	    keymap = { preset = 'super-tab' },

	    appearance = {
		-- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
		-- Adjusts spacing to ensure icons are aligned
		nerd_font_variant = 'mono'
	    },

	    -- (Default) Only show the documentation popup when manually triggered
	    completion = { documentation = { auto_show = false } },

	    -- Default list of enabled providers defined so that you can extend it
	    -- elsewhere in your config, without redefining it, due to `opts_extend`
	    sources = {
		default = { 'lsp', 'path', 'snippets', 'buffer' },
	    },

	    -- (Default) Rust fuzzy matcher for typo resistance and significantly better performance
	    -- You may use a lua implementation instead by using `implementation = "lua"` or fallback to the lua implementation,
	    -- when the Rust fuzzy matcher is not available, by using `implementation = "prefer_rust"`
	    --
	    -- See the fuzzy documentation for more information
	    fuzzy = { implementation = "prefer_rust_with_warning" }
	},
	opts_extend = { "sources.default" },
    }
}
