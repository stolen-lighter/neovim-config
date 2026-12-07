vim.keymap.set("n", "<leader>f", "za", { desc = "Toggle fold under cursor" })

vim.keymap.set('n', '<leader>;', 'mzA;<Esc>`zo', { desc = "Append semicolon and preserve cursor position" })
vim.keymap.set('n', '<leader>[', 'A {<CR>}<Esc>==O', { desc = "Append block and fix indent" })
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set("n", "<Esc>", function()
    vim.cmd("nohlsearch")
    for _, win in ipairs(vim.api.nvim_list_wins()) do
        if vim.api.nvim_win_get_config(win).relative ~= "" then
            vim.api.nvim_win_close(win, false)
        end
    end
end, { desc = "Clear search highlight and close floating windows" })

vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
    callback = function(args)
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = args.buf, desc = "Go to definition" })
        vim.keymap.set({ "n", "v" }, "<leader>cf", function()
            vim.lsp.buf.format({ async = true })
        end, { buffer = args.buf, desc = "Format buffer" })
    end,
})
