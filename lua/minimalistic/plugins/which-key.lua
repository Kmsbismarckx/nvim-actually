return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    init = function()
        vim.o.timeout = true
        vim.o.timeoutlen = 500
    end,
    opts = {
        -- your configurations comes here
        -- ore leave it empty to use the defaults settings
        -- refer to the configuration section below
    },
}
