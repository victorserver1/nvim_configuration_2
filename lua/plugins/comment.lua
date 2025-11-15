return {
  {
    "numToStr/Comment.nvim",
    event = "VeryLazy", -- Se carga cuando ya estás usando NeoVim
    config = function()
      require("Comment").setup({
        -- Opciones útiles por defecto
        padding = true, -- agrega un espacio entre el comentario y el código
        sticky = true, -- mantiene el cursor en posición
        ignore = "^$", -- no comentar líneas en blanco
        -- Mapeos por defecto activados
        mappings = {
          basic = true,
          extra = true,
        },
      })
    end,
  },
}
