return {
    -- Colorscheme
    {
        "avoonix/pink-as-fox.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            vim.cmd.colorscheme("pink-as-fox")

            local transparent_groups = {
                "Normal",
                "NormalNC",
                "SignColumn",
                "LineNr",
                "EndOfBuffer",
                "NonText",
                "NvimTreeNormal",
                "NvimTreeNormalNC",
                "NvimTreeEndOfBuffer"
            }

            for _, group in ipairs(transparent_groups) do
                vim.api.nvim_set_hl( 0, group, { bg = "none", ctermbg = "none" } )
            end
        end,
    },
}
