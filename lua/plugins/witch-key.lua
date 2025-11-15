return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    config = function()
      local wk = require("which-key")

      ---------------------------------------------------------------------------
      -- Config básica (API nueva: usa `win` y sin `margin`)
      ---------------------------------------------------------------------------
      wk.setup({
        plugins = {
          spelling = false,
        },
        icons = {
          breadcrumb = "»",
          separator = "➜",
          group = "+",
        },
        win = {
          border = "rounded",
          padding = { 2, 2, 2, 2 }, -- 👈 sin margin
        },
        layout = {
          spacing = 4,
        },
      })

      -- Recomendado para which-key
      vim.o.timeout = true
      vim.o.timeoutlen = 500

      ---------------------------------------------------------------------------
      -- NUEVA SPEC: wk.add
      ---------------------------------------------------------------------------
      wk.add({
        -------------------------------------------------------------------------
        -- Grupos principales <leader> (Space)
        -------------------------------------------------------------------------
        { "<leader>f", group = "files / buscar",        mode = "n" }, -- fzf-lua
        { "<leader>e", group = "explorer",              mode = "n" }, -- neo-tree
        { "<leader>t", group = "terminal / TODO",       mode = "n" }, -- toggleterm + todo
        { "<leader>x", group = "trouble / diag",        mode = "n" }, -- trouble.nvim
        { "<leader>h", group = "git hunks",             mode = "n" }, -- gitsigns
        { "<leader>g", group = "git",                   mode = "n" }, -- reservado
        { "<leader>c", group = "código (LSP)",          mode = "n" }, -- code actions
        { "<leader>a", group = "AI / Avante",           mode = { "n", "v" } }, -- Avante

        -------------------------------------------------------------------------
        -- LSP
        -------------------------------------------------------------------------
        { "gd",         desc = "Ir a definición (LSP)",           mode = "n" },
        { "gr",         desc = "Ver referencias (LSP)",           mode = "n" },
        { "K",          desc = "Hover / documentación LSP",       mode = "n" },
        { "<F2>",       desc = "Renombrar símbolo (LSP)",         mode = "n" },
        { "<leader>ca", desc = "Code actions (LSP)",              mode = "n" },

        -------------------------------------------------------------------------
        -- Navegación diagnósticos / git / TODO
        -------------------------------------------------------------------------
        { "[",  group = "← anterior",                  mode = "n" },
        { "[d", desc = "Error anterior (diagnostic)",  mode = "n" },
        { "[h", desc = "Hunk anterior (git)",          mode = "n" },
        { "[t", desc = "TODO anterior",                mode = "n" },

        { "]",  group = "→ siguiente",                 mode = "n" },
        { "]d", desc = "Siguiente error (diagnostic)", mode = "n" },
        { "]h", desc = "Siguiente hunk (git)",         mode = "n" },
        { "]t", desc = "Siguiente TODO",               mode = "n" },

        -------------------------------------------------------------------------
        -- FZF
        -------------------------------------------------------------------------
        { "<leader>ff", desc = "FZF: buscar archivos",           mode = "n" },
        { "<leader>fg", desc = "FZF: buscar texto (live grep)",  mode = "n" },
        { "<leader>fb", desc = "FZF: buffers",                   mode = "n" },
        { "<leader>fh", desc = "FZF: ayuda",                     mode = "n" },

        -------------------------------------------------------------------------
        -- TODO-comments
        -------------------------------------------------------------------------
        { "<leader>td", desc = "TODOs en FZF (TodoFzf)",         mode = "n" },

        -------------------------------------------------------------------------
        -- Trouble
        -------------------------------------------------------------------------
        { "<leader>xx", desc = "Trouble: diagnósticos (workspace)",      mode = "n" },
        { "<leader>xX", desc = "Trouble: diagnósticos (archivo actual)", mode = "n" },
        { "<leader>xq", desc = "Trouble: quickfix",                       mode = "n" },
        { "<leader>xl", desc = "Trouble: loclist",                        mode = "n" },
        { "<leader>xt", desc = "Trouble: TODOs (Trouble)",                mode = "n" },

        -------------------------------------------------------------------------
        -- GitSigns
        -------------------------------------------------------------------------
        { "<leader>hs", desc = "Git: stage hunk",                mode = "n" },
        { "<leader>hr", desc = "Git: reset hunk",                mode = "n" },
        { "<leader>hp", desc = "Git: preview hunk",              mode = "n" },
        { "<leader>hb", desc = "Git: toggle blame línea actual", mode = "n" },

        -------------------------------------------------------------------------
        -- Neo-tree
        -------------------------------------------------------------------------
        { "<leader>e",  desc = "Neo-tree: explorador de archivos", mode = "n" },

        -------------------------------------------------------------------------
        -- Avante (asumiendo que ya tienes keys en avante.lua)
        -------------------------------------------------------------------------
        { "<leader>aa", desc = "Avante: ask",                    mode = { "n", "v" } },
        { "<leader>ae", desc = "Avante: edit",                   mode = { "n", "v" } },
        { "<leader>ar", desc = "Avante: refresh (selección)",    mode = "v" },
      })
    end,
  },
}
