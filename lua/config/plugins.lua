-- ~/.config/nvim/lua/config/plugins.lua
return require("lazy").setup({


  -- UI helpers
  {
    "folke/which-key.nvim",
    opts = {}
  },

  -- Fuzzy finder
  {
    "nvim-telescope/telescope.nvim",
    branch = "master",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require("telescope").setup({
        defaults = {
          file_ignore_patterns = { "node_modules", "dist", "build", ".git" },
          preview = {
            treesitter = false,
          },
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
    version = "*",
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

  { "williamboman/mason.nvim", config = true },

  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "mason.nvim", "nvim-lspconfig" },
  },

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

  "L3MON4D3/LuaSnip",

  -- Git integration
  { "lewis6991/gitsigns.nvim", opts = {} },

  -- Status line
  {
    "nvim-lualine/lualine.nvim",
    opts = {
      options = {
        theme = "auto",
        icons_enabled = false,
        component_separators = "",
        section_separators = "",
        globalstatus = true,
      },
      sections = {
        lualine_a = { "mode" },
        lualine_b = {},
        lualine_c = {
          {
            "filename",
            path = 1,
            symbols = {
              modified = " ●",
              readonly = " 󰌾",
              unnamed = "[No Name]",
              newfile = "[New]",
            },
          },
        },
        lualine_x = {},
        lualine_y = { "progress" },
        lualine_z = { "location" },
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = { "filename" },
        lualine_x = { "location" },
        lualine_y = {},
        lualine_z = {},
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
        mode = "buffers",
        numbers = "none",
        diagnostics = "nvim_lsp",
        diagnostics_update_in_insert = false,
        separator_style = "thin",
        show_buffer_icons = false,
        show_buffer_close_icons = true,
        show_close_icon = false,
        buffer_close_icon = "󰅖",
        show_tab_indicators = true,
        show_duplicate_prefix = false,
        always_show_bufferline = true,
        offsets = {
          {
            filetype = "NvimTree",
            text = "Files",
            text_align = "left",
            separator = true,
          },
        },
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
      "nvim-tree/nvim-web-devicons",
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

      vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#f5c2e7", bold = true })
      vim.api.nvim_set_hl(0, "AlphaButtons", { fg = "#fab387", bold = true })
      vim.api.nvim_set_hl(0, "AlphaShortcut", { fg = "#f38ba8", bold = true })
      vim.api.nvim_set_hl(0, "AlphaFooter", { fg = "#94e2d5", bold = true })

      dashboard.section.header.val = {
        "",
        "███╗   ██╗██╗██╗  ██╗██╗  ██╗ ██████╗",
        "████╗  ██║██║╚██╗██╔╝██║  ██║██╔═══██╗",
        "██╔██╗ ██║██║ ╚███╔╝ ███████║██║   ██║",
        "██║╚██╗██║██║ ██╔██╗ ██╔══██║██║   ██║",
        "██║ ╚████║██║██╔╝ ██╗██║  ██║╚██████╔╝",
        "╚═╝  ╚═══╝╚═╝╚═╝  ╚═╝╚═╝  ╚═╝ ╚═════╝",
        "",
        "  N I X H O  ",
        "",
        "[ code. focus. destroy. ]",
        "",
      }

      dashboard.section.buttons.val = {
        dashboard.button("f", "[F] 󰈞  Find file", ":Telescope find_files<CR>"),
        dashboard.button("r", "[R]   Recent files", ":Telescope oldfiles<CR>"),
        dashboard.button("e", "[E]   New file", ":ene <BAR> startinsert <CR>"),
        dashboard.button("s", "[S]   Settings", ":e $MYVIMRC<CR>"),
        dashboard.button("q", "[Q]   Quit", ":qa<CR>"),
      }

      dashboard.section.footer.val = "⚡ <leader>ff to move fast • catppuccin + alpha"

      dashboard.section.header.opts.hl = "AlphaHeader"
      dashboard.section.header.opts.position = "center"
      dashboard.section.buttons.opts.hl = "AlphaButtons"
      dashboard.section.buttons.opts.hl_shortcut = "AlphaShortcut"
      dashboard.section.buttons.opts.position = "center"
      dashboard.section.footer.opts.hl = "AlphaFooter"
      dashboard.section.footer.opts.position = "center"

      dashboard.config.layout = {
        { type = "padding", val = 5 },
        dashboard.section.header,
        { type = "padding", val = 2 },
        dashboard.section.buttons,
        { type = "padding", val = 1 },
        dashboard.section.footer,
      }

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
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",
      "hrsh7th/cmp-buffer",
      "hrsh7th/cmp-path",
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
        mapping = cmp.mapping.preset.insert({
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

          ["<CR>"] = cmp.mapping.confirm({ select = true }),
        }),

        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
        }, {
          { name = "buffer" },
          { name = "path" },
        }),
      })
    end,
  },

  -- GitHub Copilot
  {
    "github/copilot.vim",
    event = "InsertEnter",
    config = function()
      -- Configurar keymaps para Copilot
      vim.g.copilot_no_tab_map = true
      vim.g.copilot_assume_mapped = true

      -- Keymaps personalizados
      vim.api.nvim_set_keymap("i", "<M-Tab>", 'copilot#Accept("<CR>")', { silent = true, expr = true, script = true })
      vim.api.nvim_set_keymap("i", "<M-]>", "<Plug>(copilot-next)", { silent = true })
      vim.api.nvim_set_keymap("i", "<M-[>", "<Plug>(copilot-previous)", { silent = true })
      vim.api.nvim_set_keymap("i", "<C-ñ>", "<Plug>(copilot-dismiss)", { silent = true })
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
      require("telescope").lazy_extension("lazygit")
    end,
  },

  --#endregion
  {
    "folke/lazy.nvim",
    opts = {
      rocks = {
        enabled = false
      }
    }
  }
}, {
    rocks = {
        enabled = false
    }
})
