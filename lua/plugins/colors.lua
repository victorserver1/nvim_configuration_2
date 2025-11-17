return {
	{
		"scottmckendry/cyberdream.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("cyberdream").setup({
				transparent = true,
				-- Puedes ajustar más opciones como glow/neón si lo soporta
				glow = true,
			})
			vim.cmd("colorscheme cyberdream")
		end,
	},
}
