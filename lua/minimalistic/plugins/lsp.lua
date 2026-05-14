return {
    "neovim/nvim-lspconfig",
    dependencies = {
        { "williamboman/mason.nvim", config = true },
        "williamboman/mason-lspconfig.nvim",
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        "saghen/blink.cmp",
        { "j-hui/fidget.nvim", opts = {} },
    },
    config = function()
        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("minimalistic-lsp-attach", { clear = true }),
            callback = function(event)
                local map = function(keys, func, desc, mode)
                    mode = mode or "n"
                    vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
                end
                local lsp = vim.lsp

                map("gd", function()
                    Snacks.picker.lsp_definitions()
                end, "[G]oto [D]efinition")
                map("gr", function()
                    Snacks.picker.lsp_references()
                end, "[G]oto [R]eferences")
                map("gI", function()
                    Snacks.picker.lsp_implementations()
                end, "[G]oto [I]mplementation")
                map("<leader>D", function()
                    Snacks.picker.lsp_type_definitions()
                end, "Type [D]efinition")
                map("<leader>ds", function()
                    Snacks.picker.lsp_symbols()
                end, "[D]ocument [S]ymbols")
                map("<leader>ws", function()
                    Snacks.picker.lsp_workspace_symbols()
                end, "[W]orkspace [S]ymbols")

                map("K", lsp.buf.hover, "Hover Documentation")
                map("<leader>rn", lsp.buf.rename, "[R]e[n]ame")
                map("<leader>ca", lsp.buf.code_action, "[C]ode [A]ction", { "n", "x" })
                map("gD", lsp.buf.declaration, "[G]oto [D]eclaration")

                local client = lsp.get_client_by_id(event.data.client_id)

                if client and client:supports_method(lsp.protocol.Methods.textDocument_documentHighlight) then
                    local group = vim.api.nvim_create_augroup("lsp-highlight", { clear = false })
                    vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
                        buffer = event.buf,
                        group = group,
                        callback = lsp.buf.document_highlight,
                    })
                    vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
                        buffer = event.buf,
                        group = group,
                        callback = lsp.buf.clear_references,
                    })
                end

                if client and client:supports_method(lsp.protocol.Methods.textDocument_inlayHint) then
                    map("<leader>th", function()
                        lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }))
                    end, "[T]oggle Inlay [H]ints")
                end
            end,
        })

        local capabilities = require("blink.cmp").get_lsp_capabilities()

        local servers = {
            vtsls = {},
            rust_analyzer = {
                settings = {
                    ["rust-analyzer"] = {
                        checkOnSave = { command = "clippy" },
                        inlayHints = {
                            enable = true,
                            showParameterNames = true,
                        },
                    },
                },
            },
            lua_ls = {
                settings = {
                    Lua = {
                        completion = { callSnippet = "Replace" },
                        diagnostics = { globals = { "vim" } },
                    },
                },
            },
            html = {},
            cssls = {},
            jsonls = {},
            yamlls = {},
        }

        require("mason").setup()
        local ensure_installed = vim.tbl_keys(servers or {})
        vim.list_extend(ensure_installed, { "stylua" })
        require("mason-tool-installer").setup({ ensure_installed = ensure_installed })

        require("mason-lspconfig").setup({
            handlers = {
                function(server_name)
                    local server = servers[server_name] or {}
                    server.capabilities = vim.tbl_deep_extend("force", {}, capabilities, server.capabilities or {})
                    require("lspconfig")[server_name].setup(server)
                end,
            },
        })
    end,
}
