vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.splitbelow = true
vim.opt.splitright = true

vim.opt.wrap = false

vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4

-- Synchronizes the system clipboard
-- with Neovim's clipboard
vim.opt.clipboard = "unnamedplus"

vim.opt.scrolloff = 10

vim.opt.virtualedit = "block"

vim.opt.inccommand = "split"

vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.undofile = true
vim.opt.signcolumn = "yes"
vim.opt.smartcase = true
vim.opt.signcolumn = "yes"

vim.opt.termguicolors = true

vim.g.mapleader = " "

-- Disable netrw for nvim-tree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Set up diagnostics
vim.diagnostic.config({
    virtual_text = false,
    virtual_lines = true,

})

vim.opt.title = true

-- Show trailing spaces and tabs natively
vim.opt.list = true
vim.opt.listchars = { tab = "» ", trail = "·", nbsp = "␣" }

-- Automatically strip trailing whitespace and trailing blank lines on save
vim.api.nvim_create_autocmd("BufWritePre", {
    group = vim.api.nvim_create_augroup("TrimTrailspace", { clear = true }),
    pattern = "*",
    callback = function()
        if vim.bo.filetype == "markdown" or not vim.bo.modifiable then
            return
        end
        local view = vim.fn.winsaveview()
        -- 1. Strip trailing spaces/tabs from all lines
        vim.cmd([[keeppatterns %s/\s\+$//e]])
        -- 2. Strip trailing blank lines at EOF (matching MiniTrailspace.trim_last_lines)
        vim.cmd([[keeppatterns %s/\($\n\s*\)\+\%$//e]])
        vim.fn.winrestview(view)
    end,
})

-- Native folding (Treesitter with automatic indent fallback)
vim.o.foldenable = true
vim.o.foldlevel = 99
vim.o.foldlevelstart = 99
vim.o.foldcolumn = "0"
vim.o.fillchars = [[eob: ,fold: ,foldopen:,foldsep: ,foldclose:]]

function _G.custom_foldtext()
    local line = vim.fn.getline(vim.v.foldstart)
    local count = vim.v.foldend - vim.v.foldstart + 1
    return string.format("%s  󰁂 %d lines", line, count)
end

vim.o.foldtext = "v:lua.custom_foldtext()"

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("NativeFolding", { clear = true }),
    callback = function(args)
        if pcall(vim.treesitter.get_parser, args.buf) then
            vim.wo.foldmethod = "expr"
            vim.wo.foldexpr = "v:lua.vim.treesitter.foldexpr()"
        else
            vim.wo.foldmethod = "indent"
        end
    end,
})
