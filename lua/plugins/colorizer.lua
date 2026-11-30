return {
    {
        "NvChad/nvim-colorizer.lua",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            filetypes = { "*" },
            user_default_options = {
                RGB = true,
                RRGGBB = true,
                names = true,
                RRGGBBAA = true,  -- This enables the 8-character transparency hexes
                rgb_fn = true,    -- This enables rgb()
                hsl_fn = true,    -- This enables hsl()
                css = true,
                css_fn = true,    -- This enables rgba() and hsla()
                mode = "background",
            },
        },
    },
}
