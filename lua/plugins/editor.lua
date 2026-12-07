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
    },

    {
        'nvim-mini/mini.indentscope',
        version = false,
        ft = 'python',
        opts = {
            symbol = '│',
            options = { try_as_border = true },
        },
        init = function()
            vim.api.nvim_create_autocmd({ 'FileType', 'BufEnter' }, {
                group = vim.api.nvim_create_augroup('PythonOnlyIndentscope', { clear = true }),
                callback = function(args)
                    vim.b[args.buf].miniindentscope_disable = vim.bo[args.buf].filetype ~= 'python'
                end,
            })
        end,
    },
}
