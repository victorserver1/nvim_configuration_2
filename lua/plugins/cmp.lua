-- ~/.config/nvim/lua/plugins/cmp.lua
-- Autocompletado "decente":
-- - nvim-cmp: motor de completado
-- - LuaSnip: snippets
-- - cmp-nvim-lsp: fuente LSP
-- - cmp-buffer, cmp-path: buffer y rutas
-- - friendly-snippets: muchos snippets ya hechos

return {
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter", -- se carga cuando entras en modo Insert
    dependencies = {
      "L3MON4D3/LuaSnip",             -- motor de snippets
      "saadparwaiz1/cmp_luasnip",     -- usar LuaSnip como fuente
      "hrsh7th/cmp-nvim-lsp",         -- fuente: LSP
      "hrsh7th/cmp-buffer",           -- fuente: palabras del buffer
      "hrsh7th/cmp-path",             -- fuente: rutas de archivos
      "rafamadriz/friendly-snippets", -- muchos snippets pre-hechos
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      -----------------------------------------------------------------------
      -- Cargar snippets estilo VSCode desde friendly-snippets
      -----------------------------------------------------------------------
      require("luasnip.loaders.from_vscode").lazy_load()

      -----------------------------------------------------------------------
      -- Configuración principal de nvim-cmp
      -----------------------------------------------------------------------
      cmp.setup({
        -- Cómo expandir snippets cuando el LSP/envíe uno
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },

        ---------------------------------------------------------------------
        -- Mapeos en modo Insert (y Select) para manejar el menú de completado
        ---------------------------------------------------------------------
        mapping = cmp.mapping.preset.insert({
          -- Ctrl+Space: forzar apertura del menú de completado
          ["<C-Space>"] = cmp.mapping.complete(),

          -- Enter: confirmar la sugerencia seleccionada.
          -- select = true -> si no hay nada seleccionado, acepta la primera.
          ["<CR>"] = cmp.mapping.confirm({ select = true }),

          -- Tab: siguiente ítem del menú o saltar en snippet
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback() -- comportamiento normal de Tab
            end
          end, { "i", "s" }),

          -- Shift+Tab: ítem anterior del menú o saltar atrás en snippet
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),

        ---------------------------------------------------------------------
        -- Fuentes de completado:
        -- Primero LSP y snippets, luego buffer y paths
        ---------------------------------------------------------------------
        sources = cmp.config.sources({
          { name = "nvim_lsp" }, -- completado inteligente del LSP
          { name = "luasnip" },  -- snippets
        }, {
          { name = "buffer" },   -- palabras del buffer actual
          { name = "path" },     -- rutas de archivos
        }),
      })
    end,
  },
}
