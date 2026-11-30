return {
    {
        'altermo/ultimate-autopair.nvim',
        event={'InsertEnter','CmdlineEnter'},
        branch='v0.6', --recommended as each new version will have breaking changes
        opts={
            --Config goes here
        },
    },

    {
        'Aasim-A/scrollEOF.nvim',
        event = {'CursorMoved', 'WinScrolled'},
        opts = {},
        config = function()
            require('scrollEOF').setup()
        end,
    },
}
