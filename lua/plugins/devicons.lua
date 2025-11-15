return {
  {
    "nvim-tree/nvim-web-devicons",
    lazy = true, -- Se cargará cuando lo necesite otro plugin
    config = function()
      require("nvim-web-devicons").setup({
        -- Config básica, puedes personalizar por tipo de archivo después
        default = true, -- usa un ícono por defecto si no encuentra uno específico
        color_icons = true, -- colorea los íconos según el archivo
      })
    end,
  },
}
