--declaramos variables
local opt = vim.opt
local g = vim.g

--Lider -> espacio
g.mapleader = " "
g.maplocalleader = " "
-- Ajustes basicos de Neovim

opt.number = true -- mostrar el numero de linea
opt.relativenumber = true --usar numeros relativos
opt.cursorline = true --Resalta la linea actual
opt.termguicolors = true --usar colores bonitos
opt.signcolumn = "yes" -- siempre muestra los signos para LSP o git

-- Tabulador y sangria
opt.expandtab = true --convierte los tabuladores en espacios
opt.shiftwidth = 2 -- sangria de 2 espacios
opt.tabstop = 2 -- un tabulador es = 2 espacios
opt.smartindent = true -- indentacion inteligente

-- Búsqueda con / y?
opt.ignorecase = true -- Ignorar mayúsculas en busqueda
opt.smartcase = true -- Si usas mayusculas la cosa cambia
opt.incsearch = true -- Buscar mientras escribes

-- Ventanas
opt.splitright = true -- Nuevos splits a la derecha
opt.splitbelow = true -- Nuevos splits abajo

-- Desempeño
opt.updatetime = 250 -- Respuesta más rápida para plugins
opt.scrolloff = 8 -- Margen al hacer scroll

--activar del clipboard
opt.clipboard = "unnamedplus"

opt.swapfile = false -- Desactiva la recuperacion
opt.backup = false -- Desactiva la creacion de archivos respaldo

-- opciones de autocompletado para no insertar cosas no deseadas
opt.completeopt = { "menu", "menuone", "noselect" }
