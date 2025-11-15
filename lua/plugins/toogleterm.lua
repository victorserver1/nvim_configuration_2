return {
	"akinsho/toggleterm.nvim",
	version = "*",
	config = function()
		require("toggleterm").setup({
			size = 15, -- alto por defecto en horizontal
			open_mapping = [[<C-\>]], -- Ctrl + \
			hide_numbers = true,
			shade_terminals = true,
			shading_factor = 2,
			direction = "horizontal", -- terminal flotante por defecto
			float_opts = {
				border = "rounded",
			},
		})

		-- Mapeos para trabajar dentro de la terminal
		function _G.set_terminal_keymaps()
			local opts = { buffer = 0 }
			-- Esc para volver a normal
			vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], opts)
			-- Moverse entre splits
			vim.keymap.set("t", "<C-h>", [[<C-\><C-n><C-W>h]], opts)
			vim.keymap.set("t", "<C-j>", [[<C-\><C-n><C-W>j]], opts)
			vim.keymap.set("t", "<C-k>", [[<C-\><C-n><C-W>k]], opts)
			vim.keymap.set("t", "<C-l>", [[<C-\><C-n><C-W>l]], opts)
		end

		vim.cmd("autocmd! TermOpen term://* lua set_terminal_keymaps()")
	end,
}
