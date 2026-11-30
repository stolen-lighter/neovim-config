local java_root_markers = {
    "pom.xml",
    "build.gradle",
    "build.gradle.kts",
    "settings.gradle",
    "settings.gradle.kts",
    "mvnw",
    "gradlew",
    ".project",
    ".classpath",
}

local function is_java_project()
    if vim.fs.root(vim.fn.getcwd(), java_root_markers) ~= nil then
        return true
    end
    local arg = vim.fn.argv(0)
    if type(arg) == "string" and arg ~= "" then
        return vim.fs.root(vim.fn.fnamemodify(arg, ":p"), java_root_markers) ~= nil
    end
    return false
end

return {
    "nvim-java/nvim-java",
    cond = is_java_project,
    lazy = false,
    dependencies = {
        "neovim/nvim-lspconfig",
        "mfussenegger/nvim-dap",
        "JavaHello/spring-boot.nvim",
        "MunifTanjim/nui.nvim",
    },
    config = function()
        require("java").setup({
            jdk = {
                auto_install = true,
            },
        })

        vim.lsp.enable("jdtls")
    end,
}
