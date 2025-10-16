local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.o.tabstop=2
vim.o.shiftwidth=2
vim.o.softtabstop=2
vim.o.expandtab=true

vim.o.mouse=""
vim.o.number=true

require("lazy").setup({
  spec = {
    {"nvim-treesitter/nvim-treesitter", branch = "main"},
    {
      "folke/tokyonight.nvim",
      lazy = false,
      priority = 1000,
      opts = {},
      config = function()
        vim.cmd([[colorscheme tokyonight-storm]])
      end,
    },
    {
      "HakonHarnes/img-clip.nvim",
      event = "VeryLazy",
      opts = {
        -- add options here
        -- or leave it empty to use the default settings
      },
      keys = {
        -- suggested keymap
        { "<leader>p", "<cmd>PasteImage<cr>", desc = "Paste image from system clipboard" },
      },
    },
    { 'echasnovski/mini.hipatterns',
      version = '*',
      event = "VeryLazy",
      opts = function()
        local hi = require("mini.hipatterns")
        return {
          highlighters = {
            hex_color = hi.gen_highlighter.hex_color({ priority = 2000 }),
            shorthand = {
              pattern = "()#%x%x%x()%f[^%x%w]",
              group = function(_, _, data)
                ---@type string
                local match = data.full_match
                local r, g, b = match:sub(2, 2), match:sub(3, 3), match:sub(4, 4)
                local hex_color = "#" .. r .. r .. g .. g .. b .. b

                return MiniHipatterns.compute_hex_color_group(hex_color, "bg")
              end,
              extmark_opts = { priority = 2000 },
            },
            fixme = { pattern = '%f[%w]()FIXME()%f[%W]', group = 'MiniHipatternsFixme' },
            hack  = { pattern = '%f[%w]()HACK()%f[%W]',  group = 'MiniHipatternsHack'  },
            todo  = { pattern = '%f[%w]()TODO()%f[%W]',  group = 'MiniHipatternsTodo'  },
            note  = { pattern = '%f[%w]()NOTE()%f[%W]',  group = 'MiniHipatternsNote'  },
          },
        }
      end
    },
    {
      "folke/which-key.nvim",
      event = "VeryLazy",
      opts = {
        spec = {
          { "<leader>g", group = "git" },
          { "<leader>gh", group = "hunk" },
        },
      },
      keys = {
        {
          "<leader>?",
          function()
            require("which-key").show({ global = false })
          end,
          desc = "Buffer Local Keymaps (which-key)",
        },
      },
    },
    { 'echasnovski/mini.icons', version = '*' },
    { 'echasnovski/mini.pairs', version = '*' },
    {
      "folke/flash.nvim",
      event = "VeryLazy",
      ---@type Flash.Config
      opts = {},
      -- stylua: ignore
      keys = {
        { "s", mode = { "n", "x", "o" }, function() require("flash").jump() end, desc = "Flash" },
        { "S", mode = { "n", "x", "o" }, function() require("flash").treesitter() end, desc = "Flash Treesitter" },
        { "r", mode = "o", function() require("flash").remote() end, desc = "Remote Flash" },
        { "R", mode = { "o", "x" }, function() require("flash").treesitter_search() end, desc = "Treesitter Search" },
        { "<c-s>", mode = { "c" }, function() require("flash").toggle() end, desc = "Toggle Flash Search" },
      },
    },
    {
      "lewis6991/gitsigns.nvim",
      keys = {
        { "<leader>ghs", mode = { "n" }, function() require('gitsigns').stage_hunk() end, desc = "stage hunk" },
        { "<leader>ghr", mode = { "n" }, function() require('gitsigns').reset_hunk() end, desc = "reset hunk" },
      },
    },
    {
      "folke/snacks.nvim",
      priority = 1000,
      lazy = false,
      ---@type snacks.Config
      opts = {
        -- your configuration comes here
        -- or leave it empty to use the default settings
        -- refer to the configuration section below
        bigfile = { enabled = true },
        explorer = { enabled = true },
        indent = { enabled = false },
        input = { enabled = true },
        picker = { enabled = true },
        notifier = { enabled = false },
        quickfile = { enabled = true },
        scope = { enabled = true },
        statuscolumn = { enabled = true },
        words = { enabled = true },
      },
      keys = {
        { "<leader>gb", mode = { "n" }, function() Snacks.picker.git_log_line() end, desc = "blame line" },
        { "<leader>gg", mode = { "n" }, function() Snacks.terminal({ "gitui" }) end, desc = "open gitui" }
      }
    },
    {
      "sphamba/smear-cursor.nvim",
      opts = {},
    },
  },
  install = { colorscheme = { "tokyonight-storm" } },
  checker = { enabled = true },
})

