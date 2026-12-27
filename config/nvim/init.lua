require("vim._core.ui2").enable {}
require "user"

local function gh(path)
  return "https://github.com/" .. path
end

local hooks = function(ev)
  local name, kind = ev.data.spec.name, ev.data.kind
  if kind == "install" or kind == "update" then
    if name == "blink.cmp" then
      vim.system({ "cargo", "build", "--release" }, { cwd = ev.data.path })
    elseif name == "fff.nvim" then
      if not ev.data.active then
        vim.cmd.packadd "fff.nvim"
      end
      require("fff.download").download_or_build_binary()
    end
  end
end
vim.api.nvim_create_autocmd("PackChanged", { callback = hooks })

vim.pack.add {
  { src = gh "dmtrKovalenko/fff.nvim" },
  { src = gh "tpope/vim-fugitive" },
  { src = gh "musaubrian/minline.nvim" },
  { src = gh "junegunn/vim-easy-align" },
  { src = gh "norcalli/nvim-colorizer.lua" },
  { src = gh "tpope/vim-sleuth" },
  { src = gh "mbbill/undotree" },
  { src = gh "musaubrian/scratch.nvim" },
  { src = gh "stevearc/conform.nvim" },
  { src = gh "lewis6991/gitsigns.nvim" },
  { src = gh "musaubrian/pye.nvim" },
  { src = gh "saghen/blink.cmp", version = vim.version.range "1.x" },
  { src = gh "nvim-treesitter/nvim-treesitter" },
}

require "plugins.custom"
require "plugins.pac"
