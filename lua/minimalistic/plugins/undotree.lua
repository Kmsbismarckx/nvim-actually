return {
    "mbbill/undotree",
    config = function()
        -- Удобная клавиша для вызова дерева
        vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle, { desc = "Toggle UndoTree" })
    end,
}
