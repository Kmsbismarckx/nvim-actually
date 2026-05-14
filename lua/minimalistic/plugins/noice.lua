return {
    "folke/noice.nvim",
    event = "VeryLazy",
    dependencies = {
        "MunifTanjim/nui.nvim",
        -- "rcarriga/nvim-notify", -- Необязательно, так как у тебя есть Snacks.notifier
    },
    opts = {
        lsp = {
            -- Перехватывать документацию и сигнатуры LSP в красивые окна
            override = {
                ["vim.lsp.util.convert_input_to_markdown_lines"] = true,
                ["vim.lsp.util.stylize_markdown"] = true,
                ["cmp.entry.get_documentation"] = true,
            },
        },
        presets = {
            bottom_search = true, -- классическая полоса поиска внизу
            command_palette = true, -- строка команд по центру (Spotlight стиль)
            long_message_to_split = true, -- длинные сообщения в отдельный сплит
        },
    },
}
