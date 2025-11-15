return {
	{
		"goolord/alpha-nvim",
		event = "VimEnter",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			local alpha = require("alpha")
			local dashboard = require("alpha.themes.dashboard")

			---------------------------------------------------------------------------
			-- Header (título / ASCII)
			---------------------------------------------------------------------------
			dashboard.section.header.val = {
				"V I D I   B O O T S T R A P",
			}

			---------------------------------------------------------------------------
			-- Botones principales (adaptados a TU config)
			---------------------------------------------------------------------------
			dashboard.section.buttons.val = {
				-- fzf-lua: buscar archivos
				dashboard.button("f", "  Buscar archivo", ":lua require('fzf-lua').files()<CR>"),

				-- fzf-lua: recientes
				dashboard.button("r", "  Archivos recientes", ":lua require('fzf-lua').oldfiles()<CR>"),

				-- Neo-tree: explorador
				dashboard.button("e", "  Explorador (Neo-tree)", ":Neotree toggle left reveal<CR>"),

				-- Abrir config de nvim
				dashboard.button(
					"c",
					"  Editar configuración",
					":lua require('fzf-lua').files({ cwd = vim.fn.stdpath('config') })<CR>"
				),

				-- Avante: abrir panel o ask
				dashboard.button("a", "ﮧ  Avante (AI)", ":lua require('avante.api').ask()<CR>"),

				-- Salir
				dashboard.button("q", "  Salir", ":qa<CR>"),
			}

			---------------------------------------------------------------------------
			-- Footer
			---------------------------------------------------------------------------
			dashboard.section.footer.val = function()
				return "From zero to creation — pull yourself up and build ✨"
			end

			---------------------------------------------------------------------------
			-- Layout y setup
			---------------------------------------------------------------------------
			dashboard.config.opts.noautocmd = true
			alpha.setup(dashboard.config)
		end,
	},
}
