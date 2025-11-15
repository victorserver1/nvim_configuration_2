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

		opts = {
			provider = "copilot",

			providers = {
				copilot = {
					api_key_name = "GITHUB_TOKEN",

					endpoint = "https://models.inference.ai.azure.com",
					model = "gpt-4o-mini",
					temperature = 0.4,

					extra_req = {
						max_tokens = 2048,
					},
				},
			},
		},
	},
}
