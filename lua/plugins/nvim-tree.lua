return {
    -- File tree (nvim tree)
    {
        "nvim-tree/nvim-tree.lua",
        cmd = { "NvimTreeToggle", "NvimTreeFocus" },
        -- Keyboard shortcut to toggle the tree
        keys = {
            { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file explorer" }
        },
        version = "*",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        opts = { view = { width = 30 }, filters = { dotfiles = false } },

    },
}
