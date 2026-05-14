return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        picker = {
            enabled = true,
            ui_select = true, -- замена vim.ui.select
            -- Настройки отображения как в твоем Telescope
            formatters = {
                file = {
                    filename_first = true, -- Это делает ровно то, что твой string.format("%s (%s)", tail, path)
                },
            },

            -- Глобальные настройки окон
            win = {
                input = {
                    keys = {
                        ["<C-j>"] = { "list_down", mode = { "i", "n" } },
                        ["<C-k>"] = { "list_up", mode = { "i", "n" } },
                    },
                },
            },

            -- Настройка конкретных пикеров (твоя тема dropdown)
            sources = {
                files = {
                    layout = { preset = "dropdown", preview = false }, -- Тема dropdown для поиска файлов
                },
            },
        },
        -- Остальные модули для полного набора
        input = { enabled = true },
        notifier = { enabled = true },
        scope = { enabled = true },
    },
    keys = {
        -- Твои основные бинды
        {
            "<leader>ff",
            function()
                Snacks.picker.files()
            end,
            desc = "Find Files",
        },
        {
            "<leader>fg",
            function()
                Snacks.picker.grep()
            end,
            desc = "Live Grep",
        },
        {
            "<leader>fd",
            function()
                Snacks.picker.buffers()
            end,
            desc = "Buffers",
        },
        -- Умный поиск (бонус, попробуй!)
        {
            "<leader><space>",
            function()
                Snacks.picker.smart()
            end,
            desc = "Smart Find",
        },
    },
}
