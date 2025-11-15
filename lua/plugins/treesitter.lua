return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter-textobjects",
    },
    opts = {
      -- Lenguajes que se van a instalar (puedes añadir/quitar)
      ensure_installed = {
        "lua",
        "vim",
        "vimdoc",
        "bash",
        "json",
        "yaml",
        "markdown",
        "markdown_inline",
        "dockerfile",
        "python",
        "javascript",
        "typescript",
        "tsx",
        "html",
        "css",
        "query",
        "gitcommit",
        "toml",
      },

      -- Instalar parsers que falten al abrir un archivo
      auto_install = true,

      -- Indentación basada en Treesitter
      indent = {
        enable = true,
      },

      -- Coloreado / highlight
      highlight = {
        enable = true,
        -- Desactivar automáticamente en archivos muy grandes
        disable = function(lang, buf)
          local max_filesize = 500 * 1024 -- 500 KB
          local ok, stats = pcall(vim.loop.fs_stat, vim.api.nvim_buf_get_name(buf))
          if ok and stats and stats.size > max_filesize then
            return true
          end
        end,
        additional_vim_regex_highlighting = false,
      },

      -- Selección incremental (muy útil)
      incremental_selection = {
        enable = true,
        keymaps = {
          init_selection = "gnn",        -- empezar selección
          node_incremental = "grn",      -- expandir al siguiente nodo
          scope_incremental = "grc",     -- expandir al scope (if, loop, etc.)
          node_decremental = "grm",      -- reducir selección
        },
      },

      -- Textobjects: seleccionar y moverse por bloques lógicos
      textobjects = {
        select = {
          enable = true,
          lookahead = true, -- “auto-jump” al siguiente objeto
          keymaps = {
            -- Funciones
            ["af"] = "@function.outer",
            ["if"] = "@function.inner",
            -- Clases / structs
            ["ac"] = "@class.outer",
            ["ic"] = "@class.inner",
            -- Condicionales
            ["ai"] = "@conditional.outer",
            ["ii"] = "@conditional.inner",
            -- Bucles
            ["al"] = "@loop.outer",
            ["il"] = "@loop.inner",
          },
        },

        move = {
          enable = true,
          set_jumps = true, -- añade al jumplist (Ctrl+o / Ctrl+i)
          goto_next_start = {
            ["]m"] = "@function.outer",
            ["]]"] = "@class.outer",
          },
          goto_previous_start = {
            ["[m"] = "@function.outer",
            ["[["] = "@class.outer",
          },
        },

        swap = {
          enable = true,
          swap_next = {
            ["<leader>sn"] = "@parameter.inner",
          },
          swap_previous = {
            ["<leader>sp"] = "@parameter.inner",
          },
        },
      },
    },

    config = function(_, opts)
      require("nvim-treesitter.configs").setup(opts)
    end,
  },
}
