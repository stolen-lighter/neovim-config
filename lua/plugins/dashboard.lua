return {
    {
        'nvimdev/dashboard-nvim',
        event = 'VimEnter',
        -- It's best practice to add ascii.nvim as a dependency here
        -- so lazy.nvim ensures it loads before the dashboard
        dependencies = {
            'nvim-tree/nvim-web-devicons',
            {
                'MaximilianLloyd/ascii.nvim',
                dependencies = { "MunifTanjim/nui.nvim" }
            }
        },
        config = function()
            -- 1. Load the ascii module first
            local ascii = require("ascii")
            vim.api.nvim_create_autocmd("FileType", {
                pattern = "dashboard",
                callback = function()
                    vim.b.minitrailspace_disable = true
                    vim.b.colorizer_disable = true
                    vim.opt_local.list = false
                end,
            })
            require('dashboard').setup {
                theme = 'doom',
                config = {
                    -- 2 & 3. Place header inside 'config' and assign it directly
                    header = ascii.get_random_global(),

                    -- The doom theme requires center buttons to be defined
                    center = {
                        { action = "lua require('fzf-lua').files({ cwd = '~/coding' })", desc = ' Find file',       icon = ' ', key = 'f' },
                        { action = "lua vim.api.nvim_input('<Space>fd')",   desc = ' Find directory',    icon = ' ', key = 'd' },
                        { action = "lua require('fzf-lua').live_grep({ cwd = '~/coding' })",  desc = ' Find text',       icon = ' ', key = 'g' },
                        { action = 'Lazy',                 desc = ' Lazy Plugins',    icon = '󰒲 ', key = 'l' },
                        { action = 'qa',                   desc = ' Quit',            icon = ' ', key = 'q' },
                    },
                },
            }
        end,
    }
}
