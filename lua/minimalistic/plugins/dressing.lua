return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        dashboard = { enabled = true },
        notifier = { enabled = true },
        bigfile = { enabled = true },
        words = { enabled = true },
        indent = { enabled = true },
        terminal = { enabled = true },
    },
    keys = {
        {
            "<leader>j",
            function()
                Snacks.terminal()
            end,
            desc = "Terminal",
        },
        {
            "<leader>nh",
            function()
                Snacks.notifier.show_history()
            end,
            desc = "Notification History",
        },
        {
            "]]",
            function()
                Snacks.words.jump(1)
            end,
            desc = "Next Reference",
        },
        {
            "[[",
            function()
                Snacks.words.jump(-1)
            end,
            desc = "Prev Reference",
        },
    },
}
