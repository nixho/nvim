-- Tree-sitter configuration
-- ~/.config/nvim/lua/config/treesitter.lua

require('nvim-treesitter.configs').setup {
  -- A list of parser names, or "all" (the five listed parsers should always be installed)
  ensure_installed = {
    "c",
    "lua",
    "vim",
    "vimdoc",
    "query",
    "javascript",
    "typescript",
    "python",
    "rust",
    "go",
    "html",
    "css",
    "json",
    "yaml",
    "toml",
    "markdown",
    "markdown_inline",
    "bash",
  },

  -- Install parsers synchronously (only applied to `ensure_installed`)
  sync_install = false,

  -- Automatically install missing parsers when entering buffer
  auto_install = true,

  -- List of parsers to ignore installing (for "all")
  ignore_install = {},

  highlight = {
    -- Disabled globally as a stability workaround.
    -- The current Neovim 0.12.x + parser/query combination is still throwing
    -- runtime errors in the Tree-sitter highlighter, so we fall back to Vim's
    -- built-in syntax highlighting for now.
    enable = false,

    -- Keep the known problematic parsers documented here for later recovery.
    disable = { "markdown", "markdown_inline", "php" },

    -- We intentionally avoid mixing legacy syntax + Tree-sitter highlight while
    -- the runtime is unstable.
    additional_vim_regex_highlighting = false,
  },

  indent = {
    enable = true,
  },

  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = "gnn",
      node_incremental = "grn",
      scope_incremental = "grc",
      node_decremental = "grm",
    },
  },

  -- textobjects intentionally disabled for now.
  -- This config does not declare nvim-treesitter-textobjects yet, and keeping
  -- the setup minimal is safer while stabilizing Tree-sitter on Neovim 0.12.x.
}
