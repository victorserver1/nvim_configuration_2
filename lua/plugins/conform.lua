return {
	---------------------------------------------------------------------------
	-- 1. Conform: formateo de archivos
	---------------------------------------------------------------------------
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" }, -- Ejecutar al guardar
		cmd = { "ConformInfo" },
		config = function()
			local conform = require("conform")

			conform.setup({
				formatters_by_ft = {
					-- Web
					javascript = { "prettier" },
					typescript = { "prettier" },
					javascriptreact = { "prettier" },
					typescriptreact = { "prettier" },
					vue = { "prettier" },
					astro = { "prettier" },
					html = { "prettier" },

					-- Estilos
					css = { "prettier" },
					scss = { "prettier" },
					sass = { "prettier" },

					-- Datos
					json = { "prettier" },
					yaml = { "prettier" },

					-- Markdown
					markdown = { "prettier" },

					-- Otros lenguajes
					lua = { "stylua" },
					dockerfile = { "dockerfmt" }, -- si te da lata, puedes comentarlo
				},

				-- Auto-formatear al guardar
				format_on_save = {
					lsp_fallback = true, -- si no hay formateador, intenta usar LSP
					timeout_ms = 1000,
				},
			})

			-- Atajo manual por si lo quieres usar:
			-- <leader>f para formatear el buffer actual
			vim.keymap.set({ "n", "v" }, "<leader>f", function()
				conform.format()
			end, { desc = "Formatear con Conform" })
		end,
	},

	---------------------------------------------------------------------------
	-- 2. Mason Tool Installer: instala los formatters automáticamente
	---------------------------------------------------------------------------
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = {
			"mason-org/mason.nvim",
		},
		event = "VeryLazy",
		config = function()
			require("mason-tool-installer").setup({
				ensure_installed = {
					"prettier", -- para JS/TS/HTML/CSS/JSON/MD
					"stylua", -- para Lua
					"dockerfmt", -- para Dockerfile (si no lo usas, quítalo de aquí también)
				},
				auto_update = false,
				run_on_start = true, -- 🔥 instala lo que falte al abrir Neovim
			})
		end,
	},
}
