return {
	"nvim-lualine/lualine.nvim",
	dependencies = {
		"nvim-tree/nvim-web-devicons", -- iconos en la barra
	},
	config = function()
		require("lualine").setup({
			options = {
				theme = "auto", -- colores según el tema activo (Aura en tu caso)
				section_separators = "",
				component_separators = "",
				icons_enabled = true,
				globalstatus = true, -- barra única para todas las ventanas
			},

			sections = {
				lualine_a = { "mode" }, -- NORMAL, INSERT, VISUAL…
				lualine_b = { "branch", "diff" }, -- rama git + cambios
				lualine_c = { "filename" }, -- nombre del archivo
				lualine_x = {
					"encoding",
					"fileformat",
					"filetype",
				},
				lualine_y = { "progress" }, -- línea actual / total
				lualine_z = { "location" }, -- columna y línea exacta
			},

			inactive_sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = { "filename" },
				lualine_x = { "location" },
				lualine_y = {},
				lualine_z = {},
			},
		})
	end,
}
