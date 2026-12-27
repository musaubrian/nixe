require "plugins.pac.lsp"
require "plugins.pac.blink"
require "plugins.pac.conform"
require "plugins.pac.treesitter"
require "plugins.pac.fff"

require("minline").setup()
require("gitsigns").setup()
require("pye_nvim").setup { base_venv = "~/.base_venv" }
