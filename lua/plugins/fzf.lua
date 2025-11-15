return {
	{
		"ibhagwan/fzf-lua",
		dependencies = {
			"nvim-tree/nvim-web-devicons", -- iconos bonitos (ya lo usas)
		},
		cmd = "FzfLua", -- se carga al usar :FzfLua o los keymaps
		keys = {
			{
				"<leader>ff",
				function()
					require("fzf-lua").files()
				end,
				desc = "FZF: buscar archivos",
			},
			{
				"<leader>fg",
				function()
					require("fzf-lua").live_grep()
				end,
				desc = "FZF: buscar texto",
			},
			{
				"<leader>fb",
				function()
					require("fzf-lua").buffers()
				end,
				desc = "FZF: buffers",
			},
			{
				"<leader>fh",
				function()
					require("fzf-lua").help_tags()
				end,
				desc = "FZF: ayuda",
			},
		},
		config = function()
			local fzf = require("fzf-lua")

			fzf.setup({
				-- preset simple
				"default",
				winopts = {
					height = 0.85,
					width = 0.80,
					row = 0.5,
					col = 0.5,
					border = "rounded",
					preview = {
						layout = "flex", -- preview a la derecha o abajo según espacio
						flip_columns = 120,
					},
				},
				files = {
					prompt = "Files❯ ",
					git_icons = true,
					file_icons = true,
					color_icons = true,
				},
				grep = {
					prompt = "Grep❯ ",
					input_prompt = "Grep > ",
					-- si tienes ripgrep instalado, esto lo aprovecha
					rg_opts = [[--hidden --glob !.git/ --line-number --column --smart-case]],
				},
			})
		end,
	},
}
