return {
    {
        "ThePrimeagen/harpoon",
        branch = "harpoon2",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-telescope/telescope.nvim", -- required since you call it below
        },
        config = function()
            local harpoon = require("harpoon")
            harpoon:setup()

            -- Add current file
            vim.keymap.set("n", "<leader>ha", function()
                harpoon:list():add()
            end, { desc = "Harpoon: add file" })

            -- Quick menu
            vim.keymap.set("n", "<leader>hh", function()
                harpoon.ui:toggle_quick_menu(harpoon:list())
            end, { desc = "Harpoon: quick menu" })

            -- Select slots 1-4
            vim.keymap.set("n", "<leader>1", function() harpoon:list():select(1) end, {desc = "goto harpoon file 1"})
            vim.keymap.set("n", "<leader>2", function() harpoon:list():select(2) end, {desc = "goto harpoon file 2"})
            vim.keymap.set("n", "<leader>3", function() harpoon:list():select(3) end, {desc = "goto harpoon file 3"})
            vim.keymap.set("n", "<leader>4", function() harpoon:list():select(4) end, {desc = "goto harpoon file 4"})

            -- Prev / next
            vim.keymap.set("n", "<C-S-P>", function() harpoon:list():prev() end, {desc = "Harpoon next"})
            vim.keymap.set("n", "<C-S-N>", function() harpoon:list():next() end, {desc = "Harpoon prev."})

            -- Telescope picker (moved off <C-e> to avoid the collision)
            local conf = require("telescope.config").values
            local function toggle_telescope(harpoon_files)
                local file_paths = {}
                for _, item in ipairs(harpoon_files.items) do
                    table.insert(file_paths, item.value)
                end
                require("telescope.pickers").new({}, {
                    prompt_title = "Harpoon",
                    finder = require("telescope.finders").new_table({ results = file_paths }),
                    previewer = conf.file_previewer({}),
                    sorter = conf.generic_sorter({}),
                }):find()
            end

            vim.keymap.set("n", "<leader>ht", function()
                toggle_telescope(harpoon:list())
            end, { desc = "Harpoon: open in Telescope" })
	end,
    },
}
