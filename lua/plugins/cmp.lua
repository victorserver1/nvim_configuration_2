-- lua/plugins/cmp.lua

return {
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"hrsh7th/cmp-cmdline",
			"L3MON4D3/LuaSnip",
			"saadparwaiz1/cmp_luasnip",
		},
		config = function()
			local cmp = require("cmp")

			cmp.setup({
				snippet = {
					expand = function(args)
						-- si usas LuaSnip:
						require("luasnip").lsp_expand(args.body)
					end,
				},

				mapping = {
					-- ENTER: confirma la sugerencia seleccionada (sin autoselect loco)
					["<CR>"] = cmp.mapping.confirm({
						behavior = cmp.ConfirmBehavior.Replace,
						select = false, -- no aceptar nada si tú no lo elegiste
					}),

					-- ↓ siguiente sugerencia
					["<Down>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_next_item()
						else
							fallback()
						end
					end, { "i", "c" }),

					-- ↑ sugerencia anterior
					["<Up>"] = cmp.mapping(function(fallback)
						if cmp.visible() then
							cmp.select_prev_item()
						else
							fallback()
						end
					end, { "i", "c" }),

					-- Scroll docs (opcional)
					["<C-b>"] = cmp.mapping.scroll_docs(-4),
					["<C-f>"] = cmp.mapping.scroll_docs(4),

					-- Lanzar completado manual (opcional)
					["<C-Space>"] = cmp.mapping.complete(),

					-- IMPORTANTE: Tab no controla cmp → queda libre para Copilot
					["<Tab>"] = function(fallback)
						fallback()
					end,
					["<S-Tab>"] = function(fallback)
						fallback()
					end,
				},

				sources = cmp.config.sources({
					{ name = "nvim_lsp" },
					{ name = "luasnip" },
					{ name = "path" },
					{ name = "buffer" },
				}),
			})

			-- Si luego quieres también cmp en la línea de comandos, aquí iría config extra
		end,
	},
}
