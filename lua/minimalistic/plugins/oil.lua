return {
    "stevearc/oil.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
        require("oil").setup({
            default_file_explorer = true,
            columns = {
                "icon",
                -- "permissions",
                -- "size",
                -- "mtime",
            },
            skip_confirm_for_simple_edits = true,
            view_options = {
                show_hidden = true, -- Показывать скрытые файлы (.env, .gitignore и т.д.)
                is_hidden_file = function(name, bufnr)
                    return vim.startswith(name, "..") -- Скрываем только системные ".."
                end,
            },
            keymaps = {
                ["g?"] = "actions.show_help",
                ["<CR>"] = "actions.select", -- Открыть файл
                ["<C-v>"] = "actions.select_vsplit", -- Открыть в вертикальном сплите
                ["<C-p>"] = "actions.preview", -- Предпросмотр файла (очень удобно!)
                ["<C-c>"] = "actions.close",
                ["-"] = "actions.parent", -- На уровень выше
                ["_"] = "actions.open_cwd", -- В корень проекта
                ["gs"] = "actions.change_sort",
            },
        })

        -- Удобная горячая клавиша: открыть Oil в текущей директории
        -- Нажимаете '-', и вы в проводнике
        vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
    end,
}
