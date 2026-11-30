return {
    ------------------
    ---Plugin for mason
    ------------------
    {
        "mason-org/mason-lspconfig.nvim",
        event = { "BufReadPre", "BufNewFile" },
        dependencies = {
            {"mason-org/mason.nvim", opts = {} },
            "neovim/nvim-lspconfig",
            "saghen/blink.cmp",
        },
        config = function()
            local capabilities = require("blink.cmp").get_lsp_capabilities()

            vim.lsp.config("*", {
                capabilities = capabilities,
            })

            require("mason-lspconfig").setup({
                ensure_installed = {
                    "clangd",
                    "rust_analyzer",
                    "vtsls",
                    "tailwindcss",
                    "lua_ls"
                },
            })

            vim.lsp.config('qmlls', {
                capabilities = capabilities,
                cmd = {
                    "qmlls",
                    "-E",
                    "-I", "/usr/lib/qt6/qml"
                }
            })
            vim.lsp.enable('qmlls')
        end,
    },
}
