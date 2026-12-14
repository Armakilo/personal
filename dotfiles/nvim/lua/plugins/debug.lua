return{
    {
	'mfussenegger/nvim-dap',
	dependencies = {
	    'mfussenegger/nvim-dap-python',
	    'igorlfs/nvim-dap-view'
	},
	keys = {
	    {'<leader>dt', '<cmd>DapViewToggle<cr>', {desc = 'Toggle debug view'}},
	    {'<leader>db', '<cmd>DapToggleBreakpoint<cr>', {desc = 'Debug toggle breakpoint'}},
	    {'<leader>dc', '<cmd>DapContinue<cr>', {desc = 'Debug continue'}},
	    {'<leader>dw', '<cmd>DapViewWatch<cr>', {desc = 'Debug watch'}},
	},
	config = function()
	    local dap = require('dap')
	    dap.adapters.gdb = {
		type = "executable",
		command = "gdb",
		args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
	    }
	    dap.configurations.c = {
		{
		    name = "Launch",
		    type = "gdb",
		    request = "launch",
		    program = function()
			return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
		    end,
		    args = {}, -- provide arguments if needed
		    cwd = "${workspaceFolder}",
		    stopAtBeginningOfMainSubprogram = false,
		},
		{
		    name = "Select and attach to process",
		    type = "gdb",
		    request = "attach",
		    program = function()
			return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
		    end,
		    pid = function()
			local name = vim.fn.input('Executable name (filter): ')
			return require("dap.utils").pick_process({ filter = name })
		    end,
		    cwd = '${workspaceFolder}'
		},
		{
		    name = 'Attach to gdbserver :1234',
		    type = 'gdb',
		    request = 'attach',
		    target = 'localhost:1234',
		    program = function()
			return vim.fn.input('Path to executable: ', vim.fn.getcwd() .. '/', 'file')
		    end,
		    cwd = '${workspaceFolder}'
		}
	    }
	    dap.configurations.cpp = dap.configurations.c
	    dap.configurations.rust = dap.configurations.c
	    require('dap-python').setup('python')
		require('dap-view').setup({
			winbar = {
				sections = {
					"watches",
					"scopes",
					"exceptions",
					"breakpoints",
					"threads",
					"repl",
					"console", -- merges [dap-terminal] into the main window
				},
			},
		})
	end,
    }
}
