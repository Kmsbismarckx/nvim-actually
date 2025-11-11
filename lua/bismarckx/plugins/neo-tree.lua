return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons", -- optional, but recommended
  },
  lazy = false, -- neo-tree will lazily load itself
  keys = {
    { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Toggle file explorer" },
    { "<leader>gs", "<cmd>Neotree git_status<cr>", desc = "Toggle git status" },
  },
  ---@module 'neo-tree'
  ---@type neotree.Config
  opts = {
    -- options go here
    close_if_last_window = true,
    window = {
      position = "right",  -- ← This moves it to the right
      width = 35,
    },
    filesystem = {
      follow_current_file = { enabled = true },
      filtered_items = {
        hide_gitignored = true,
      },
    },
  },
}

