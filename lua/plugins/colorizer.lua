return {
	{
		"NvChad/nvim-colorizer.lua",
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			require("colorizer").setup({
				filetypes = { "css", "scss", "sass", "javascriptreact", "typescriptreact", "html" },
				user_default_options = {
					tailwind = true, -- detecta colores de tailwind también
				},
			})
		end,
	},
}
