return {
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"nvim-tree/nvim-web-devicons", -- ya lo usas en devicons.lua
			"MunifTanjim/nui.nvim",
		},
		cmd = "Neotree",
		keys = {
			{
				"<leader>e",
				function()
					-- Toggle sidebar izquierda, como VS Code
					require("neo-tree.command").execute({
						toggle = true,
						position = "left",
						source = "filesystem",
						reveal = true,
					})
				end,
				desc = "Neo-tree: Explorador de archivos",
			},
		},
		opts = {
			close_if_last_window = true, -- si solo queda el tree, se cierra
			popup_border_style = "rounded",
			enable_git_status = true,
			enable_diagnostics = true,

			filesystem = {
				follow_current_file = {
					enabled = true, -- se mueve al archivo actual
				},
				use_libuv_file_watcher = true, -- refresca cambios automáticamente
				filtered_items = {
					visible = false,
					hide_dotfiles = false, -- si quieres ocultar dotfiles ponlo en true
					hide_gitignored = true,
				},
			},

			window = {
				position = "left", -- 👈 sidebar izquierda
				width = 30,
			},
		},
	},
}
