return {
	{
		"CopilotC-Nvim/CopilotChat.nvim",
		dependencies = {
			{ "nvim-lua/plenary.nvim", branch = "master" },
		},
		build = "make tiktoken",
		opts = {
			-- See Configuration section for options
			model = "gpt-4.0", -- AI model to use
			temperature = 0.1, -- Lower = focused, higher = creative
			window = {
				layout = "vertical", -- 'vertical', 'horizontal', 'float'
				width = 0.5, -- 50% of screen width
			},
			auto_insert_mode = true,
		},
		keys = {
			{ "<leader>io", ":CopilotChatToggle<CR>", desc = "Toggle Copilot Chat" },
			{ "<leader>ie", ":CopilotChatExplain<CR>", desc = "Explain code" },
			{ "<leader>if", ":CopilotChatFix<CR>", desc = "Fix code" },
			{ "<leader>it", ":CopilotChatTests<CR>", desc = "Generate tests" },
		},
	},
}
