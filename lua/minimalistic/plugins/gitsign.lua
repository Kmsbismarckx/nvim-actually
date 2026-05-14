return {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" }, -- Загружать только при открытии файлов
    opts = {
        signs = {
            add = { text = "▎" },
            change = { text = "▎" },
            delete = { text = "" },
            topdelete = { text = "" },
            changedelete = { text = "▎" },
        },
        -- Включаем "GitLens" эффект (автор строки в конце)
        current_line_blame = true,
        current_line_blame_opts = {
            delay = 500,
            virt_text_pos = "eol",
        },
        on_attach = function(bufnr)
            local gs = package.loaded.gitsigns

            local function map(mode, l, r, opts)
                opts = opts or {}
                opts.buffer = bufnr
                vim.keymap.set(mode, l, r, opts)
            end

            -- Навигация: Прыгаем по изменениям (Hunks)
            map("n", "]h", gs.next_hunk, { desc = "Next Git Hunk" })
            map("n", "[h", gs.prev_hunk, { desc = "Prev Git Hunk" })

            -- Быстрые действия с куском кода прямо в файле
            map("n", "<leader>hp", gs.preview_hunk, { desc = "Preview Hunk" })
            map("n", "<leader>hr", gs.reset_hunk, { desc = "Reset Hunk" })
            map("n", "<leader>hs", gs.stage_hunk, { desc = "Stage Hunk" })

            -- Детальный Blame (всплывающее окно с инфой о коммите)
            map("n", "<leader>hb", function()
                gs.blame_line({ full = true })
            end, { desc = "Blame Line" })
        end,
    },
}
