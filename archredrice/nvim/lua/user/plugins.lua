-- user/plugins.lua
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  } )
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
  -- Gerenciador de Arquivos (Telescope)
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.x",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      local builtin = require("telescope.builtin")
      vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Buscar Arquivos" })
      vim.keymap.set("n", "<leader>fg", builtin.live_grep, { desc = "Buscar Texto (grep)" })
      vim.keymap.set("n", "<leader>fb", builtin.buffers, { desc = "Listar Buffers" })
      vim.keymap.set("n", "<leader>fh", builtin.help_tags, { desc = "Buscar Ajuda" })
    end,
  },

  -- Árvore de Arquivos (Nvim-Tree)
  {
    "nvim-tree/nvim-tree.lua",
    config = function()
      require("nvim-tree").setup({})
      vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>", { desc = "Alternar NvimTree" })
    end,
  },

  -- Plugins de Produtividade e Edição
  { "tpope/vim-fugitive", lazy = false, cmd = { "Git" } }, -- Integração Git
  { "tpope/vim-rhubarb", lazy = true }, -- Suporte a Github no Fugitive
  { "lewis6991/gitsigns.nvim", config = true }, -- Sinais de Git na coluna lateral

  -- Plugins de Interface
  { "lukas-reineke/indent-blankline.nvim", main = "ibl", opts = {} }, -- Linhas de indentação

  -- Plugins de Movimentação
  { "ggandor/leap.nvim", config = true }, -- Movimentação rápida

  -- Plugins de Texto
  { "windwp/nvim-autopairs", config = true }, -- Auto-fechamento de parênteses/chaves

  -- Statusline (Lualine)
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          icons_enabled = true,
          theme = "auto",
          component_separators = { left = "", right = "" },
          section_separators = { left = "", right = "" },
          disabled_filetypes = { "NvimTree", "lazy" },
          always_divide_middle = true,
          globalstatus = true,
        },
        sections = {
          lualine_a = { "mode" },
          lualine_b = { "branch", "diff", "diagnostics" },
          lualine_c = { { "filename", path = 1 } },
          lualine_x = { "encoding", "fileformat", "filetype" },
          lualine_y = { "progress" },
          lualine_z = { "location" },
        },
        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = { { "filename", path = 1 } },
          lualine_x = { "location" },
          lualine_y = {},
          lualine_z = {},
        },
        tabline = {},
        extensions = { "nvim-tree" },
      })
    end,
  },

  -- Syntax Highlight (Treesitter)
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        ensure_installed = { "c", "lua", "vim", "vimdoc", "query", "python", "javascript", "html", "css" },
        sync_install = false,
        auto_install = true,
        highlight = { enable = true },
        indent = { enable = true },
      })
    end,
  },

  -- LSP (LSP-Zero)
  {
    "VonHeikemen/lsp-zero.nvim",
    branch = "v3.x",
    dependencies = {
      { "neovim/nvim-lspconfig" },
      { "williamboman/mason.nvim" },
      { "williamboman/mason-lspconfig.nvim" },
      { "hrsh7th/nvim-cmp" },
      { "hrsh7th/cmp-nvim-lsp" },
      { "L3MON4D3/LuaSnip" },
    },
    config = function()
      require("user.lsp")
    end,
  },

  -- Comentários
  {
    "numToStr/Comment.nvim",
    opts = {},
    lazy = false,
    config = function()
      require("Comment").setup()
      vim.keymap.set("n", "<leader>/", "gcc", { desc = "Comentar/Descomentar linha" })
      vim.keymap.set("v", "<leader>/", "gc", { desc = "Comentar/Descomentar seleção" })
    end,
  },

  -- Ícones
  { "nvim-tree/nvim-web-devicons", lazy = true },
}

require("lazy").setup(plugins, {})
