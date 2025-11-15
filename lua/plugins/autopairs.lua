return {
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter", -- Se carga solo cuando entras en modo inserción
    dependencies = {
      "hrsh7th/nvim-cmp", -- Para integración de autocompletado
    },
    config = function()
      local autopairs = require("nvim-autopairs") 

      autopairs.setup({
        -- Opciones útiles
        disable_filetype = { "TelescopePrompt", "vim" },
        check_ts = true, -- Integración con treesitter para pares inteligentes
        fast_wrap = {},  -- Envolver texto con pares (usa <M-e> por defecto)
      })

      -- Integración con nvim-cmp
      local cmp_autopairs = require("nvim-autopairs.completion.cmp")
      local cmp = require("cmp")

      cmp.event:on(
        "confirm_done",
        cmp_autopairs.on_confirm_done()
      )
    end,
  },
}
