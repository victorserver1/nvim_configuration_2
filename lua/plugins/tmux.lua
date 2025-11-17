return {
	{
		"christoomey/vim-tmux-navigator",
		config = function()
			-- Desactiva el mapeo del <C-l> de Neovim
			vim.g.tmux_navigator_no_wrap = 1
			vim.g.tmux_navigator_disable_when_zoomed = 1
		end,
	},
}
