return {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
        options = {
            theme = "auto", -- Подстраивается под твою цветовую схему
            component_separators = "|",
            section_separators = "",
        },
        sections = {
            lualine_a = { "branch" },
            lualine_b = { "diagnostics" },
            lualine_c = { { "filename", path = 1 } }, -- Показывать относительный путь
            lualine_x = { "encoding", "filetype" },
            lualine_y = { "progress" },
            lualine_z = { "location" },
        },
    },
}
