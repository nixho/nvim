-- ~/.config/nvim/lua/config/plugins.lua
return require("lazy").setup({


  -- UI helpers
  { "folke/which-key.nvim", opts = {} },

  -- Fuzzy finder
  {
    "nvim-telescope/telescope.nvim",
    branch = "0.1.x",
    dependencies = { "nvim-lua/plenary.nvim" },

    config = function()

      require("telescope").setup({
        defaults = {
          file_ignore_patterns = { "node_modules", "dist", "build", ".git" },
          layout_strategy = "horizontal",
          layout_config = {
            horizontal = {
              prompt_position = "bottom",
              preview_width = 0.50,
              results_width = 0.9,
            },
          },
        },
      })
    end,
  },

  -- Syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup({
        highlight = {
          enable = true,
        },
        -- Enable injections
        injections = {
          enable = true,
        },
      })
    end,
  },


  -- LSP support: plugin installation only. Runtime setup (servers, attach, capabilities)
  -- lives in lua/config/lsp.lua.
  "neovim/nvim-lspconfig",
  { "williamboman/mason.nvim" },
  { "williamboman/mason-lspconfig.nvim", dependencies = { "mason.nvim", "nvim-lspconfig" } },

  -- Completion UI: mappings, sources, and cmdline setup.
  -- The LSP capability bridge (cmp_nvim_lsp) lives in lua/config/lsp.lua.
  {
    "hrsh7th/nvim-cmp",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
      "L3MON4D3/LuaSnip",
      "saadparwaiz1/cmp_luasnip",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")

      cmp.setup({
        snippet = {
          expand = function(args)
            luasnip.lsp_expand(args.body)
          end,
        },
        window = {
          completion = cmp.config.window.bordered(),
          documentation = cmp.config.window.bordered(),
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-b>"] = cmp.mapping.scroll_docs(-4),
          ["<C-f>"] = cmp.mapping.scroll_docs(4),
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<C-e>"] = cmp.mapping.abort(),
          ["<CR>"] = cmp.mapping.confirm({ select = true }),
          ["<Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then
              luasnip.expand_or_jump()
            else
              fallback()
            end
          end, { "i", "s" }),
          ["<S-Tab>"] = cmp.mapping(function(fallback)
            if cmp.visible() then
              cmp.select_prev_item()
            elseif luasnip.jumpable(-1) then
              luasnip.jump(-1)
            else
              fallback()
            end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
        }, {
          { name = "buffer" },
          { name = "path" },
        }),
      })

      -- Buffer source for `/` and `?`
      cmp.setup.cmdline({ "/", "?" }, {
        mapping = cmp.mapping.preset.cmdline(),
        sources = { { name = "buffer" } },
      })

      -- Cmdline & path source for `:`
      cmp.setup.cmdline(":", {
        mapping = cmp.mapping.preset.cmdline(),
        sources = cmp.config.sources({ { name = "path" } }, { { name = "cmdline" } }),
      })
    end,
  },

  -- Git integration
  { "lewis6991/gitsigns.nvim", opts = {} },

  -- Status line
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        theme = "auto",
      },
    },
  },

  -- Buffer line (tabs)
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {
      options = {
        show_close_icon = true,
        show_buffer_close_icons = true,
        show_tab_indicators = true,
        diagnostics = "nvim_lsp",
        diagnostics_indicator = function(count, level, diagnostics_dict, context)
          local icon = level:match("error") and " "
            or level:match("warn") and " "
            or level:match("info") and " "
            or ""
          return icon .. count
        end,
      },
    },
  },

  -- Indentation guides
  {
    "lukas-reineke/indent-blankline.nvim",
    main = "ibl",
    opts = {
      indent = { char = "│" },
      scope = { enabled = false },
    },
  },

  -- File explorer
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = {
      "nvim-tree/nvim-web-devicons", -- optional but recommended icons
    },
    config = function()
      require("nvim-tree").setup {}
    end
  },

  -- Colorscheme
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        integrations = {
          lualine = false,
          treesitter = true,
          mason = true,
          which_key = true,
          nvimtree = true,
          telescope = true,
          cmp = true,
          gitsigns = true,
          notify = true,
          noice = true,
          native_lsp = {
            enabled = true,
          },
        }
      })
      vim.cmd.colorscheme "catppuccin-mocha"
    end
  },

  -- Dashboard
  {
    "goolord/alpha-nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      -- ASCII header/banner
      dashboard.section.header.val = {
        "",
        "",
        "  ███╗   ██╗██╗██╗  ██╗██╗  ██╗ ██████╗ ",
        "  ████╗  ██║██║╚██╗██╔╝██║  ██║██╔═══██╗",
        "  ██╔██╗ ██║██║ ╚███╔╝ ███████║██║   ██║",
        "  ██║╚██╗██║██║ ██╔██╗ ██╔══██║██║   ██║",
        "  ██║ ╚████║██║██╔╝ ██╗██║  ██║╚██████╔╝",
        "  ╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝ ",
        "          [ Neovim Powered 🚀 ]         ",
        "",
      }

      -- Buttons
      dashboard.section.buttons.val = {
        dashboard.button("e", "  New file", ":ene <BAR> startinsert <CR>"),
        dashboard.button("f", "󰈞  Find file", ":Telescope find_files<CR>"),
        dashboard.button("r", "  Recent files", ":Telescope oldfiles<CR>"),
        dashboard.button("s", "  Settings", ":e $MYVIMRC<CR>"),
        dashboard.button("q", "  Quit", ":qa<CR>"),
      }

      -- Footer
      dashboard.section.footer.val = "💡 Tip: Press <SPC> + f + f to find a file"

      -- Style
      dashboard.section.header.opts.hl = "Type"
      dashboard.section.buttons.opts.hl = "Keyword"
      dashboard.section.footer.opts.hl = "Comment"

      alpha.setup(dashboard.config)
    end,
  },

  -- Sidebar
  {
    "sidebar-nvim/sidebar.nvim",
    config = function()
      require("sidebar-nvim").setup({})
    end
  },

  -- Notify
  {
    "folke/noice.nvim",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify"
    },
    config = function()
      require("noice").setup()
    end
  },

  -- Official Copilot (github/copilot.vim)
  {
    "github/copilot.vim",
    event = "InsertEnter",
    config = function()
      -- Disable default Tab to avoid conflict with nvim-cmp
      vim.g.copilot_no_tab_map = true
      -- Accept suggestion with Alt+Tab
      vim.keymap.set("i", "<M-Tab>", 'copilot#Accept("\\<CR>")', {
        expr = true,
        replace_keycodes = false,
        desc = "Copilot: accept suggestion",
      })
      -- Navigate suggestions
      vim.keymap.set("i", "<M-]>", "<Plug>(copilot-next)",  { desc = "Copilot: next" })
      vim.keymap.set("i", "<M-[>", "<Plug>(copilot-prev)",  { desc = "Copilot: previous" })
      vim.keymap.set("i", "<C-]>", "<Plug>(copilot-dismiss)", { desc = "Copilot: dismiss" })
    end,
  },

  -- Snippets
  {
    "L3MON4D3/LuaSnip",
    dependencies = { "rafamadriz/friendly-snippets" },
    config = function()
      require("luasnip.loaders.from_vscode").lazy_load()
    end,
  },

  -- lazygit
  {
    "kdheepak/lazygit.nvim",
    cmd = "LazyGit",
    config = function()
      require("telescope").load_extension("lazygit") -- optional Telescope integration
    end,
  },



},{
  rocks   = {
    enabled = false,
  },
})
