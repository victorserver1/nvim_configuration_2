return {
	"folke/todo-comments.nvim",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"ibhagwan/fzf-lua", -- para integración con FZF
	},
	event = "VeryLazy",
	config = function()
		local todo_comments = require("todo-comments")

		todo_comments.setup({
			signs = true, -- iconitos en el signcolumn
			highlight = {
				keyword = "bg", -- resalta el fondo de TODO, FIX, etc.
			},
			keywords = {
				TODO = { icon = " ", color = "info" },
				FIX = { icon = " ", color = "error" },
				HACK = { icon = " ", color = "warning" },
				WARN = { icon = " ", color = "warning" },
				BUG = { icon = " ", color = "error" },
				NOTE = { icon = " ", color = "hint" },
			},
		})

		-- 🔁 Navegar entre TODOs/FIX/etc.
		vim.keymap.set("n", "]t", function()
			todo_comments.jump_next()
		end, { desc = "TODO siguiente" })

		vim.keymap.set("n", "[t", function()
			todo_comments.jump_prev()
		end, { desc = "TODO anterior" })

		-- 🔍 Integración con FZF: lista todos los TODO del proyecto
		-- Usa el comando built-in :TodoFzf (lo provee el plugin)
		vim.keymap.set("n", "<leader>td", function()
			vim.cmd("TodoFzf")
		end, { desc = "TODOs en FZF" })
	end,
}
