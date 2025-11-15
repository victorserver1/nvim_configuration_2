-- ~/.config/nvim/lua/plugins/lsp.lua
-- LSP "decente":
-- - Mason instala servidores automáticamente
-- - mason-lspconfig los conecta a Neovim
-- - nvim-lspconfig + vim.lsp.config() define comportamiento
-- - Se integra con nvim-cmp a través de cmp-nvim-lsp

return {
	---------------------------------------------------------------------------
	-- 1. Mason: instala servidores LSP, linters, formatters, etc.
	---------------------------------------------------------------------------
	{
		"mason-org/mason.nvim", -- Fork moderno de Mason
		opts = {}, -- equivale a: require("mason").setup({})
	},

	---------------------------------------------------------------------------
	-- 2. mason-lspconfig: conecta Mason con Neovim (LSP)
	---------------------------------------------------------------------------
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
		},
		opts = {
			-- Servidores que quieres tener SIEMPRE:
			ensure_installed = {
				"lua_ls", -- LSP para Lua (config de Neovim, plugins, etc.)
				"ts_ls", -- LSP para TypeScript / JavaScript (nuevo nombre; antes tsserver)
				"pyright", -- LSP para Pythonn,
				"cssls",
				"tailwindcss",
			},

			-- Instalación automática:
			-- Si abres un archivo de un lenguaje soportado y el LSP no está instalado,
			-- Mason lo descarga y lo instala solo.
			automatic_installation = true,
		},
	},

	---------------------------------------------------------------------------
	-- 3. nvim-lspconfig: define cómo se comportan los servidores LSP
	---------------------------------------------------------------------------
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			-- Para integrar LSP con nvim-cmp (autocompletado)
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			local lsp = vim.lsp

			-----------------------------------------------------------------------
			-- Capabilities: capacidades del cliente LSP (soporte de snippets, etc.)
			-- Esto hace que LSP y nvim-cmp se entiendan bien.
			-----------------------------------------------------------------------
			local capabilities = require("cmp_nvim_lsp").default_capabilities()

			-----------------------------------------------------------------------
			-- Config GLOBAL: se aplica a TODOS los LSP
			-----------------------------------------------------------------------
			lsp.config("*", {
				capabilities = capabilities,
			})

			-----------------------------------------------------------------------
			-- Config ESPECÍFICA: Lua (lua_ls)
			-- Muy útil para que no marque "vim" como indefinida en tu config.
			-----------------------------------------------------------------------
			lsp.config("lua_ls", {
				settings = {
					Lua = {
						diagnostics = {
							globals = { "vim" }, -- 'vim' es una global válida en Neovim
						},
					},
				},
			})

			-----------------------------------------------------------------------
			-- Config ESPECÍFICA: TypeScript / JavaScript (ts_ls)
			-----------------------------------------------------------------------
			lsp.config("ts_ls", {
				-- Aquí puedes añadir settings para tsserver/ts_ls más adelante
			})

			-----------------------------------------------------------------------
			-- Config ESPECÍFICA: Python (pyright)
			-----------------------------------------------------------------------
			lsp.config("pyright", {
				-- Aquí podrías meter análisis de tipos más estricto, etc.
				-- settings = {
				--   python = {
				--     analysis = {
				--       typeCheckingMode = "basic",
				--     },
				--   },
				-- },
			})

			--Tailwind CSS LSP
			vim.lsp.config("tailwindcss", {
				filetypes = { "html", "css", "scss", "typescriptreact", "javascriptreact", "svelte" },
			})

			-----------------------------------------------------------------------
			-- Keymaps LSP "decente", pero SIN exagerar:
			-- Los ponemos solo cuando un LSP se adjunta al buffer (LspAttach)
			-----------------------------------------------------------------------
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspKeymaps", { clear = true }),
				callback = function(args)
					local bufnr = args.buf

					-- Helper para no repetir opciones
					local function map(mode, lhs, rhs, desc)
						vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = "LSP: " .. desc })
					end

					-- Navegación y ayuda básica
					map("n", "gd", lsp.buf.definition, "Ir a definición")
					map("n", "gr", lsp.buf.references, "Ver referencias")
					map("n", "K", lsp.buf.hover, "Documentación (hover)")

					-- Refactor
					map("n", "<F2>", lsp.buf.rename, "Renombrar símbolo")
					map("n", "<leader>ca", lsp.buf.code_action, "Code actions")

					-- Errores / diagnósticos
					map("n", "[d", vim.diagnostic.goto_prev, "Error anterior")
					map("n", "]d", vim.diagnostic.goto_next, "Siguiente error")
				end,
			})

			-----------------------------------------------------------------------
			-- IMPORTANTE:
			-- - mason-lspconfig se encarga de instalar y habilitar servers.
			-- - vim.lsp.config() define su configuración.
			-- - Neovim (0.10+) usa internamente vim.lsp.enable() según esto.
			-----------------------------------------------------------------------
		end,
	},
}
