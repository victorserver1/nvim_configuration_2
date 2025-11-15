--Bootstrap de lazy.nvim      
  
-- path de lazy.vim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.loop.fs_stat(lazypath) then
        vim.fn.system({  
                "git", "clone", "--filter=blob:none",
                "https://github.com/folke/lazy.nvim.git",
                lazypath,
        })                                  
end     

--carga lazypath antes que todo
vim.opt.rtp:prepend(lazypath)

-- cargar settings
   
require("settings")

-- cargar plugins
   
require("lazy").setup("plugins")

