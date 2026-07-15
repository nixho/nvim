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
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-telescope/telescope-fzf-native.nvim",
      "nvim-telescope/telescope-ui-select.nvim",
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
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
      pcall(telescope.load_extension, "fzf")
      pcall(telescope.load_extension, "ui-select")
    end,
  },

  -- Syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    lazy = false,
    config = function()
      require("nvim-treesitter").install({
        "bash", "c", "css", "go", "html", "java", "javascript", "json",
        "lua", "markdown", "markdown_inline", "python", "query", "rust",
        "toml", "typescript", "vim", "vimdoc", "yaml",
      })

      -- The main branch has no highlight module; each buffer opts in here.
      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("TreesitterStart", { clear = true }),
        callback = function(args)
          -- markdown highlighting stays off until the upstream parser issue is fixed
          if args.match == "markdown" then
            return
          end
          if pcall(vim.treesitter.start, args.buf) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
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

  -- Git integration
  "lewis6991/gitsigns.nvim",

  -- Status line (config in ui.lua)
  "nvim-lualine/lualine.nvim",

  -- Buffer line (tabs, config in ui.lua)
  {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = "nvim-tree/nvim-web-devicons",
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

  -- File explorer (config in ui.lua)
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = "nvim-tree/nvim-web-devicons",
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
        "  N I X H O  ",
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

  -- GitHub Copilot
  {
    "github/copilot.vim",
    event = "InsertEnter",
    config = function()
      vim.g.copilot_no_tab_map = true
      vim.g.copilot_assume_mapped = true

      -- replace_keycodes = false is required for copilot#Accept (see :h copilot-maps)
      vim.keymap.set("i", "<M-Tab>", 'copilot#Accept("<CR>")', { silent = true, expr = true, replace_keycodes = false })
      vim.keymap.set("i", "<M-]>", "<Plug>(copilot-next)", { silent = true })
      vim.keymap.set("i", "<M-[>", "<Plug>(copilot-previous)", { silent = true })
      vim.keymap.set("i", "<C-ñ>", "<Plug>(copilot-dismiss)", { silent = true })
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
    dependencies = { "nvim-lua/plenary.nvim" },
  },

  -- Diffview
  {
    "sindrets/diffview.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = { "DiffviewOpen", "DiffviewFileHistory" },
  },

  -- Diagnostics / trouble
  {
    "folke/trouble.nvim",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {},
    cmd = "Trouble",
    keys = {
      { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Diagnostics (Trouble)" },
      { "<leader>xw", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Buffer Diagnostics (Trouble)" },
      { "<leader>xs", "<cmd>Trouble symbols toggle<CR>", desc = "Symbols (Trouble)" },
      { "<leader>xq", "<cmd>Trouble qflist toggle<CR>", desc = "Quickfix (Trouble)" },
    },
  },

  -- Surround: cs, ds, ys — manage brackets/quotes/tags
  { "kylechui/nvim-surround", opts = {} },

  -- Comment: gc/gcc to toggle comments
  { "numToStr/Comment.nvim", opts = {} },

  -- Highlight TODO, FIXME, HACK, NOTE in code
  {
    "folke/todo-comments.nvim",
    dependencies = "nvim-tree/nvim-web-devicons",
    opts = {},
    keys = {
      { "<leader>ft", "<cmd>TodoTelescope<CR>", desc = "Find TODO comments" },
    },
  },

  -- Cmdline modal (floating `:` prompt only — no notifications, no messages)
  {
    "folke/noice.nvim",
    dependencies = { "MunifTanjim/nui.nvim", "rcarriga/nvim-notify" },
    opts = {
      cmdline = {
        enabled = true,
        view = "cmdline_popup",
        opts = {
          position = {
            row = "50%",
            col = "50%",
          },
          size = {
            width = "auto",
            height = "auto",
          },
          border = {
            style = "rounded",
          },
        },
      },
      messages = { enabled = false },
      popupmenu = { enabled = false },
      notify = { enabled = false },
      lsp = { progress = { enabled = false } },
    },
  },

  -- Auto-close brackets, quotes, HTML tags
  { "windwp/nvim-autopairs", opts = {} },
}, {
    rocks = {
        enabled = false
    }
})
