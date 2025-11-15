return {
	{
		"yetone/avante.nvim",
		lazy = false,
		version = false,
		build = "make",

		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
			"nvim-treesitter/nvim-treesitter",
		},

		-- 🔑 Mapeos para Avante (usando la API oficial)
		keys = {
			{
				"<leader>aa",
				function()
					require("avante.api").ask()
				end,
				mode = { "n", "v" },
				desc = "Avante: ask",
			},
			{
				"<leader>ae",
				function()
					require("avante.api").edit()
				end,
				mode = { "n", "v" },
				desc = "Avante: edit",
			},
			{
				"<leader>ar",
				function()
					require("avante.api").refresh()
				end,
				mode = "v", -- refresh tiene sentido sobre selección
				desc = "Avante: refresh",
			},
		},

		opts = {
			provider = "copilot",

			providers = {
				copilot = {
					api_key_name = "GITHUB_TOKEN",
					endpoint = "https://models.inference.ai.azure.com",
					model = "gpt-4o-mini", -- el que ya tenías
					temperature = 0.4,
					extra_req = {
						max_tokens = 2048,
					},
				},
			},
		},
	},
}
