return {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local treesitter = require("nvim-treesitter.configs")

        treesitter.setup({
            ensure_installed = {
                "lua",
                "vim",
                "vimdoc",
                "markdown",
                "toml",
                "rust",
                "html",
                "css",
                "javascript",
                "typescript",
                "tsx",
                "bash",
                "json",
            },
            sync_install = false,
            highlight = {
                enable = true,
                additional_vim_regex_highlighting = false,
            },
            indent = {
                enable = true,
            },
        })

        -- use bash parser for zsh files
        vim.treesitter.language.register("bash", "zsh")
    end,
}
