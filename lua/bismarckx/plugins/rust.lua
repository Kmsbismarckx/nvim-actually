return {
	"mrcjkb/rustaceanvim",
	dependencies = {
		{
			"saecki/crates.nvim",
			tag = "stable",
			config = function()
				require("crates").setup()
			end,
		},
		{
			"rust-lang/rust.vim",
			ft = "rust",
			init = function()
				vim.g.rustfmt_autosave = 1
			end,
		},
	},
	version = "^6", -- Recommended
	ft = { "rust" },
}
