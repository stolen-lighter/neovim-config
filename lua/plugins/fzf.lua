return {
    "ibhagwan/fzf-lua",
    cmd = "FzfLua",
    keys = {
        {
            "<leader>ff",
            function()
                require("fzf-lua").files({ cwd = "~/coding" })
            end,
            desc = "Fuzzy find files in ~/coding",
        },
        {
            "<leader>fF",
            function()
                require("fzf-lua").files()
            end,
            desc = "Fuzzy find files in current directory",
        },

        {
            "<leader>fd",
            function()
                require("fzf-lua").files({
                    prompt = "Directories❯ ",
                    cwd = "~/coding",
                    fd_opts = "--type d --hidden --exclude .git",
                    actions = {
                        ["default"] = function(selected)
                            if not selected or not selected[1] then
                                return
                            end
                            local dir = vim.fn.expand("~/coding/") .. selected[1]
                            vim.cmd.cd(dir)
                            require("nvim-tree.api").tree.open({ path = dir })
                        end,
                    },

                })
            end,
            desc = "Fuzzy find directories in ~/coding"
        },
        {
            "<leader>fg",
            function()
                require("fzf-lua").live_grep({ cwd = "~/coding" })
            end,
            desc = "Live grep text in ~/coding",
        },
        {
            "<leader>fG",
            function()
                require("fzf-lua").live_grep()
            end,
            desc = "Live grep text in current directory",
        },
    },
    opts = {},
}
