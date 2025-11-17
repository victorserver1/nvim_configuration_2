return {
	{
		"debdutdeb/devcontainer.nvim",
		dependencies = { "nvim-treesitter/nvim-treesitter" },

		config = function()
			-- Asegúrate en algún momento de tener:
			-- :TSInstall json
			-- :TSInstall jsonc
			-- porque el plugin usa Treesitter para leer devcontainer.json

			require("devcontainer").setup({
				-- Usa Docker (no podman)
				container_runtime = "docker",

				-- Si en tu sistema es `docker-compose`, cambia esta línea:
				-- compose_command = "docker-compose",
				compose_command = "docker compose",

				-- Montar tu config de Neovim dentro del contenedor (opcional)
				attach_mounts = {
					neovim_config = {
						enabled = true, -- ~/.config/nvim -> /root/.config/nvim
						options = { "readonly" }, -- quita "readonly" si quieres editar desde dentro
					},
					neovim_data = {
						enabled = true, -- cache, plugins, etc.
						options = {},
					},
					neovim_state = {
						enabled = true, -- para nvim 0.8+
						options = {},
					},
				},

				-- No hagas nada automático todavía, todo manual
				autocommands = {
					init = false,
					clean = false,
					update = false,
				},

				-- Para depurar cuando algo falle
				log_level = "debug",
			})

			-- Atajos cómodos
			local map = vim.keymap.set

			-- Busca el devcontainer más cercano y lo arranca
			map("n", "<leader>ds", "<cmd>DevcontainerStart<CR>", { desc = "Devcontainer: start" })

			-- Adjuntarse a un contenedor ya iniciado
			map("n", "<leader>da", "<cmd>DevcontainerAttach<CR>", { desc = "Devcontainer: attach" })

			-- Parar el contenedor actual
			map("n", "<leader>dx", "<cmd>DevcontainerStop<CR>", { desc = "Devcontainer: stop" })

			-- Ver logs del plugin
			map("n", "<leader>dl", "<cmd>DevcontainerLogs<CR>", { desc = "Devcontainer: logs" })

			-- Editar el devcontainer.json más cercano
			map("n", "<leader>de", "<cmd>DevcontainerEditNearestConfig<CR>", { desc = "Devcontainer: edit config" })
		end,
	},
}
