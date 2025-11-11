return {
	"nvim-telescope/telescope.nvim",
	branch = "0.1.x",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		{ "nvim-telescope/telescope-ui-select.nvim" },
		{ "nvim-tree/nvim-web-devicons", enabled = vim.g.have_nerd_font },
	},
	config = function()
		local telescope = require("telescope")
		local builtin = require("telescope.builtin")
		local actions = require("telescope.actions")
		local keymap = vim.keymap -- for conciseness

		telescope.setup({
			defaults = {
				path_display = function(_, path)
					local tail = require("telescope.utils").path_tail(path)

					return string.format("%s (%s)", tail, path)
				end,
				mappings = {
					i = {
						["<C-k>"] = actions.move_selection_previous, -- move to prev result
						["<C-j>"] = actions.move_selection_next, -- move to next result
						["<C-q>"] = actions.send_selected_to_qflist + actions.open_qflist,
					},
				},
			},
			pickers = {
				find_files = {
					file_ignore_patterns = { "node_modules", "%.git", "%.venv", "%.test" },
					hidden = true,
				},
				live_grep = {
					file_ignore_patterns = { "node_modules", "%.git", "%.venv", "%.test" },
					additional_args = function(_)
						return { "--hidden" }
					end,
				},
			},
			extensions = {
				["ui-select"] = {
					require("telescope.themes").get_dropdown(),
				},
			},
		})

		telescope.load_extension("fzf")
		telescope.load_extension("ui-select")

		-- set keymaps
		keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Telescope: Find Files" })
		keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Telescope: Live Grep" })
		keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Telescope: Buffers" })
		keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Telescope: Help Tags" })
		keymap.set("n", "<leader>fr", builtin.oldfiles, { desc = "Telescope: Lists previously open files" })
		keymap.set("n", "<leader>fs", builtin.grep_string, { desc = "Telescope: Find string under cursor in cwd" })
	end,
}
