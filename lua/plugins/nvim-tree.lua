return {
  -- File tree (nvim tree)
  {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    cmd = { "NvimTreeToggle", "NvimTreeFocus" },
    keys = {
      { "<leader>e", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file explorer" },
    },
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      view = {
        width = 30,
      },
      git = {
        enable = true,
      },
      filters = {
        git_ignored = false,
        dotfiles = false,
      },
      renderer = {
        highlight_git = "name",
        icons = {
          show = {
            git = true,
          },
          glyphs = {
            git = {
              ignored = "◌",
            },
          },
        },
      },
    },
  },
}
