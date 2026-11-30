return {
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            -- Install your core parsers asynchronously
            require("nvim-treesitter").install({ "c", "lua", "vim", "vimdoc", "query" })

            -- Enable native Neovim Treesitter highlighting for every filetype with a parser
            vim.api.nvim_create_autocmd("FileType", {
                callback = function(args)
                    pcall(vim.treesitter.start, args.buf)
                end,
            })
        end,
    },
    {
        "nvim-treesitter/nvim-treesitter-textobjects",
        branch = "main",
        event = { "BufReadPost", "BufNewFile" },
        config = function()
            require("nvim-treesitter-textobjects").setup({
                select = {
                    lookahead = true,
                    selection_modes = {
                        ["@parameter.outer"] = "v",
                        ["@function.outer"] = "V",
                        ["@class.outer"] = "<c-v>",
                    },
                    include_surrounding_whitespace = true,
                },
            })

            local select = require("nvim-treesitter-textobjects.select")
            local maps = {
                ["af"] = { "@function.outer", "textobjects", "Select outer function" },
                ["if"] = { "@function.inner", "textobjects", "Select inner function" },
                ["ac"] = { "@class.outer", "textobjects", "Select outer class" },
                ["ic"] = { "@class.inner", "textobjects", "Select inner class" },
                ["as"] = { "@local.scope", "locals", "Select language scope" },
            }

            for key, spec in pairs(maps) do
                vim.keymap.set({ "x", "o" }, key, function()
                    select.select_textobject(spec[1], spec[2])
                end, { desc = spec[3] })
            end
        end,
    },
}
