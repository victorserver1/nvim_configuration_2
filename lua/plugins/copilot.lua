return {
	{
		"github/copilot.vim",
		config = function()
			-- 1) Desactiva el uso de <Tab> de Copilot
			vim.g.copilot_no_tab_map = true

			-- 2) Aceptar sugerencia con Ctrl+L en modo Insert
			vim.api.nvim_set_keymap("i", "<C-l>", 'copilot#Accept("<CR>")', {
				silent = true,
				expr = true,
				replace_keycodes = false,
			})

			-- 3) Color para el "texto fantasma" de Copilot
			vim.cmd("highlight CopilotSuggestion guifg=#6D6D6D ctermfg=8")
		end,
	},
}
