if vim.fn.has("persistent_undo") == 1 then
    local target_path = vim.fn.expand("~/.filter_nvim/undo")

    if vim.fn.isdirectory(target_path) == 0 then
        vim.fn.mkdir(target_path, "p")
    end

    vim.opt.undodir = target_path
    vim.opt.undofile = true
end

vim.cmd("let g:netrw_liststyle = 3")

local opt = vim.opt

opt.relativenumber = true
opt.number = true

-- tabs & indentation
opt.tabstop = 2 -- 2spaces for tabs
opt.shiftwidth = 2 -- 2 spaces for indent width
opt.expandtab = true -- expand tab to spaces
opt.autoindent = true -- copy indent from current line when starting new one

opt.wrap = false
opt.mouse = "a"

-- search settings
opt.ignorecase = true -- ignore case when searching
opt.smartcase = true -- if you include mixed case in your search, assumes you want case-sensitive

opt.cursorline = true
opt.sessionoptions:append("tabpages")

-- turn on termguicolors for themes
-- nedd to use iterm2

opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"

-- backspace
opt.backspace = "indent,eol,start" -- allow backspace on indent, end of line or insert mode start position

-- clipboard
opt.clipboard:append("unnamedplus") -- use system clipboard as default register

-- split windows
opt.splitright = true -- split vertical window to the right
opt.splitbelow = true -- split horizontal window to the bottom

-- Appearance of diagnostics
vim.diagnostic.config({
    virtual_text = {
        prefix = "●",
        -- Add a custom format function to show error codes
        format = function(diagnostic)
            local code = diagnostic.code and string.format("[%s]", diagnostic.code) or ""
            return string.format("%s %s", code, diagnostic.message)
        end,
    },
    underline = true,
    update_in_insert = true,
    float = {
        source = true, -- Or "if_many"
    },
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.INFO] = " ",
            [vim.diagnostic.severity.HINT] = " ",
        },
    },
    -- Make diagnostic background transparent
    on_ready = function()
        vim.cmd("highlight DiagnosticVirtualText guibg=NONE")
    end,
})
