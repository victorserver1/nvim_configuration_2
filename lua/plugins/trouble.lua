return {
	{
		"folke/trouble.nvim",
		dependencies = {
			"nvim-tree/nvim-web-devicons",
		},
		cmd = "Trouble",
		keys = {
			-- Diagnósticos
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Trouble: diagnósticos (buffer)" },
			{
				"<leader>xX",
				"<cmd>Trouble diagnostics toggle filter.buf=0<CR>",
				desc = "Trouble: diagnósticos (archivo)",
			},

			-- LSP
			{ "gR", "<cmd>Trouble lsp_references toggle<CR>", desc = "Trouble: referencias LSP" },

			-- Quickfix / loclist
			{ "<leader>xq", "<cmd>Trouble qflist toggle<CR>", desc = "Trouble: quickfix" },
			{ "<leader>xl", "<cmd>Trouble loclist toggle<CR>", desc = "Trouble: loclist" },

			-- TODOs (con todo-comments.nvim)
			{ "<leader>xt", "<cmd>Trouble todo toggle<CR>", desc = "Trouble: TODOs" },
		},
		opts = {
			use_diagnostic_signs = true, -- usa los signos de LSP en el margen
		},
	},
}
