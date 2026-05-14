return {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewFileHistory" },
    keys = {
        { "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "Открыть Git Diff / Конфликты" },
        { "<leader>gc", "<cmd>DiffviewClose<cr>", desc = "Закрыть Git Diff" },
    },
    opts = {
        enhanced_diff_hl = true, -- Улучшенная подсветка
        view = {
            merge_tool = {
                layout = "diff3_mixed", -- Удобный вид для конфликтов
            },
        },
        file_panel = {
            listing_style = "tree", -- Древовидная структура (как в VSCode)
            tree_options = {
                flatten_dirs = true,
                folder_statuses = "only_folded",
            },
            win_config = {
                position = "left",
                width = 35,
            },
        },
    },
}
