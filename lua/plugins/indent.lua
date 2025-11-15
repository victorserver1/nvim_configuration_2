return {
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl", -- Nuevo nombre del módulo
		event = { "BufReadPost", "BufNewFile" }, -- se carga solo al abrir archivos
		config = function()
			require("ibl").setup({
				indent = {
					char = "│", -- guía del indent
					tab_char = "│",
				},
				scope = {
					enabled = true,
					show_start = false,
					highlight = "Function", -- que se vea sutil con tu tema
				},
				whitespace = {
					-- No mostrar símbolos feos en espacios vacíos
					remove_blankline_trail = true,
				},
				exclude = {
					filetypes = {
						"help",
						"dashboard",
						"lazy",
						"mason",
						"Trouble",
						"nvim-tree",
						"terminal",
						"alpha",
					},
				},
			})
		end,
	},
}
