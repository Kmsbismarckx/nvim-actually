return {
    "tpope/vim-fugitive",
    config = function()
        -- Открывает главное окно Git (Status)
        vim.keymap.set("n", "<leader>gs", vim.cmd.Git, { desc = "Git Status" })

        -- Быстрые команды для синхронизации
        vim.keymap.set("n", "<leader>gp", ":Git push<CR>", { desc = "Git Push" })
        vim.keymap.set("n", "<leader>gl", ":Git pull<CR>", { desc = "Git Pull" })

        -- Разрешение конфликтов (Merge Conflicts)
        -- dl - взять версию слева (get diff left)
        -- dr - взять версию справа (get diff right)
        -- vim.keymap.set("n", "<leader>gd", ":Gdiffsplit!<CR>", { desc = "Git Diff (Conflict Resolution)" })
    end,
}
