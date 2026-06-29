-- LSP configuration
-- ~/.config/nvim/lua/config/lsp.lua

-- Single source of truth for managed language servers.
-- Add a server here to have Mason install it and the built-in LSP API enable it below.
local server_names = {
  "lua_ls",
  "pyright",
  "ts_ls",
  "html",
  "cssls",
  "jsonls",
}

-- Mason setup
require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = server_names,
})

-- LSP configuration
-- Bridge to nvim-cmp: capability advertisement and compatibility patches.
-- The completion UI itself (mappings, sources, cmdline) lives in lua/config/plugins.lua.
local cmp_nvim_lsp = require("cmp_nvim_lsp")

local function patch_lsp_client_deprecations()
  local ok_client, client_methods = pcall(require, "vim.lsp.client")
  if not ok_client then
    return
  end

  local function client_is_stopped(client)
    if vim.lsp.client_is_stopped then
      return vim.lsp.client_is_stopped(client.id)
    end

    return client_methods.is_stopped(client)
  end

  local ok_cmp_source, cmp_source = pcall(require, "cmp_nvim_lsp.source")
  if ok_cmp_source then
    cmp_source._call_client_method = function(self, method_name, ...)
      local method = client_methods[method_name]
      if type(method) == "function" then
        return method(self.client, ...)
      end

      local client_method = self.client[method_name]
      if type(client_method) == "function" then
        return client_method(self.client, ...)
      end

      return client_method
    end
  end

  cmp_nvim_lsp._on_insert_enter = function()
    local cmp = require("cmp")
    local allowed_clients = {}

    local get_clients = (
      vim.lsp.get_clients ~= nil and vim.lsp.get_clients
      or vim.lsp.get_active_clients
    )

    for _, client in ipairs(get_clients()) do
      allowed_clients[client.id] = client
      if not cmp_nvim_lsp.client_source_map[client.id] then
        local source = cmp_source.new(client)
        if source:is_available() then
          cmp_nvim_lsp.client_source_map[client.id] = cmp.register_source("nvim_lsp", source)
        end
      end
    end

    for _, client in ipairs(get_clients({ bufnr = 0 })) do
      allowed_clients[client.id] = client
      if not cmp_nvim_lsp.client_source_map[client.id] then
        local source = cmp_source.new(client)
        if source:is_available() then
          cmp_nvim_lsp.client_source_map[client.id] = cmp.register_source("nvim_lsp", source)
        end
      end
    end

    for client_id, source_id in pairs(cmp_nvim_lsp.client_source_map) do
      if not allowed_clients[client_id] or client_is_stopped(allowed_clients[client_id]) then
        cmp.unregister_source(source_id)
        cmp_nvim_lsp.client_source_map[client_id] = nil
      end
    end
  end
end

patch_lsp_client_deprecations()

-- Add additional capabilities supported by nvim-cmp
local capabilities = cmp_nvim_lsp.default_capabilities()

-- Function to run when LSP attaches to buffer
local on_attach = function(client, bufnr)
  if not vim.g.autoformat then
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
  end

  -- Enable completion triggered by <c-x><c-o>
  vim.api.nvim_buf_set_option(bufnr, 'omnifunc', 'v:lua.vim.lsp.omnifunc')

  -- Buffer local mappings
  local bufopts = { noremap=true, silent=true, buffer=bufnr }
  vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, bufopts)
  vim.keymap.set('n', 'gd', vim.lsp.buf.definition, bufopts)
  vim.keymap.set('n', 'K', vim.lsp.buf.hover, bufopts)
  vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, bufopts)
  vim.keymap.set('n', '<C-k>', vim.lsp.buf.signature_help, bufopts)
  vim.keymap.set('n', '<leader>wa', vim.lsp.buf.add_workspace_folder, bufopts)
  vim.keymap.set('n', '<leader>wr', vim.lsp.buf.remove_workspace_folder, bufopts)
  vim.keymap.set('n', '<leader>wl', function()
    print(vim.inspect(vim.lsp.buf.list_workspace_folders()))
  end, bufopts)
  vim.keymap.set('n', '<leader>D', vim.lsp.buf.type_definition, bufopts)
  vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, bufopts)
  vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, bufopts)
  vim.keymap.set('n', 'gr', vim.lsp.buf.references, bufopts)
  vim.keymap.set('n', '<leader>f', function() vim.lsp.buf.format { async = true } end, bufopts)
end

-- Per-server overrides; servers without overrides use an empty config.
local server_overrides = {
  lua_ls = {
    settings = {
      Lua = {
        runtime = {
          version = 'LuaJIT',
        },
        diagnostics = {
          globals = {'vim'},
        },
        workspace = {
          library = vim.api.nvim_get_runtime_file("", true),
        },
        telemetry = {
          enable = false,
        },
      },
    },
  },
}

-- Setup servers
for server, config in pairs(servers) do
  vim.lsp.config(server, vim.tbl_deep_extend("force", {
    on_attach = on_attach,
    capabilities = capabilities,
  }, config))
end

-- Completion setup
local cmp = require('cmp')
local luasnip = require('luasnip')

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
    ['<C-b>'] = cmp.mapping.scroll_docs(-4),
    ['<C-f>'] = cmp.mapping.scroll_docs(4),
    ['<C-Space>'] = cmp.mapping.complete(),
    ['<C-e>'] = cmp.mapping.abort(),
    ['<CR>'] = cmp.mapping.confirm({ select = true }),
    ['<Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_next_item()
      elseif luasnip.expand_or_jumpable() then
        luasnip.expand_or_jump()
      else
        fallback()
      end
    end, { 'i', 's' }),
    ['<S-Tab>'] = cmp.mapping(function(fallback)
      if cmp.visible() then
        cmp.select_prev_item()
      elseif luasnip.jumpable(-1) then
        luasnip.jump(-1)
      else
        fallback()
      end
    end, { 'i', 's' }),
  }),
  sources = cmp.config.sources({
    { name = 'nvim_lsp' },
    { name = 'luasnip' },
  }, {
    { name = 'buffer' },
    { name = 'path' },
  })
})

-- Use buffer source for `/` and `?`
cmp.setup.cmdline({ '/', '?' }, {
  mapping = cmp.mapping.preset.cmdline(),
  sources = {
    { name = 'buffer' }
  }
})

-- Use cmdline & path source for ':'
cmp.setup.cmdline(':', {
  mapping = cmp.mapping.preset.cmdline(),
  sources = cmp.config.sources({
    { name = 'path' }
  }, {
    { name = 'cmdline' }
  })
})
