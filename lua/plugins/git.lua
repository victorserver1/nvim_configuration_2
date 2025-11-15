return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		signs = {
			add = { text = "▎" },
			change = { text = "▎" },
			delete = { text = "󰐊" },
			topdelete = { text = "󰐊" },
			changedelete = { text = "▎" },
		},

		signcolumn = true,
		numhl = false,
		linehl = false,

		-- Mostrar "blame" inline (autor de la línea)
		current_line_blame = false, -- pon a true si lo quieres siempre

		preview_config = {
			border = "rounded",
		},
	},

	config = function(_, opts)
		require("gitsigns").setup(opts)

		-- Mapeos útiles
		local gs = require("gitsigns")

		vim.keymap.set("n", "]h", gs.next_hunk, { desc = "Siguiente cambio (hunk)" })
		vim.keymap.set("n", "[h", gs.prev_hunk, { desc = "Anterior cambio (hunk)" })

		vim.keymap.set("n", "<leader>hs", gs.stage_hunk, { desc = "Stage hunk" })
		vim.keymap.set("n", "<leader>hr", gs.reset_hunk, { desc = "Reset hunk" })

		vim.keymap.set("n", "<leader>hp", gs.preview_hunk, { desc = "Preview hunk" })
		vim.keymap.set("n", "<leader>hb", gs.toggle_current_line_blame, { desc = "Toggle blame inline" })
	end,
}
