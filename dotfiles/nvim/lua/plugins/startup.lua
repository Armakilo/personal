
return{
    {
        "startup-nvim/startup.nvim",
        dependencies = { "nvim-telescope/telescope.nvim", "nvim-lua/plenary.nvim"},
        config = function()

            local evil = require("startup.themes.evil")

            -- evil.body is the "Basic Commands" mapping section
            evil.body.fold_section = false
            evil.body.content = {
                { " Find File", "Telescope find_files", "<leader>ff" },
                { "󰍉 Find Workd", "Telescope live_grep", "<leader>fg" },
                { " Colorschemes", "Themery", "<leader>th" },
                { " New File", "lua require'startup'.new_file()", "<leader>nf" },
                { " Keybind Search", "Telescope keymaps", "<leader>fk" },
            },


            require "startup".setup(evil)



        end
    }
}

