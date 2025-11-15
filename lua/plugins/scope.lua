return {
	-- Resalta el bloque donde está el cursor
	{
		"echasnovski/mini.indentscope",
		version = false,
		config = function()
			local indentscope = require("mini.indentscope")

			indentscope.setup({
				symbol = "│",
				options = { try_as_border = true },
			})

			-- 👇 Desactivar en ciertos filetypes (incluye alpha)
			local disabled = { "alpha", "neo-tree", "lazy", "mason", "help", "Trouble", "dashboard" }

			vim.api.nvim_create_autocmd("FileType", {
				pattern = disabled,
				callback = function()
					vim.b.miniindentscope_disable = true
				end,
			})
		end,
	},

	-- Colores para llaves y paréntesis según profundidad
	{
		"HiPhish/rainbow-delimiters.nvim",
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			local rainbow_delimiters = require("rainbow-delimiters")
			vim.g.rainbow_delimiters = {
				highlight = {
					"RainbowDelimiterRed",
					"RainbowDelimiterYellow",
					"RainbowDelimiterBlue",
					"RainbowDelimiterOrange",
					"RainbowDelimiterGreen",
					"RainbowDelimiterViolet",
					"RainbowDelimiterCyan",
				},
			}
		end,
	},
}
