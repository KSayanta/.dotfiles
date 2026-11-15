vim.pack.add({
  { src = _G.gh('saghen/blink.cmp'), version = vim.version.range('1.*') },
})

require('blink.cmp').setup({
  keymap = {
    -- See :h blink-cmp-config-keymap
    preset = 'none',
    ['<C-space>'] = { 'show', 'show_documentation', 'hide_documentation' },
    ['<C-e>'] = { 'hide' },
    ['<Tab>'] = { 'select_and_accept', 'fallback' },
    ['<Up>'] = { 'select_prev', 'fallback' },
    ['<Down>'] = { 'select_next', 'fallback' },
    ['<C-p>'] = { 'select_prev', 'fallback_to_mappings' },
    ['<C-n>'] = { 'select_next', 'fallback_to_mappings' },
    ['<C-b>'] = { 'scroll_documentation_up', 'fallback' },
    ['<C-f>'] = { 'scroll_documentation_down', 'fallback' },
    ['<C-l>'] = { 'snippet_forward', 'fallback' },
    ['<C-h>'] = { 'snippet_backward', 'fallback' },
    ['<C-k>'] = { 'show_signature', 'hide_signature', 'fallback' },
  },

  appearance = { nerd_font_variant = 'mono' },

  completion = {
    documentation = { auto_show = false, auto_show_delay_ms = 500 },
    menu = {
      draw = {
        columns = { { 'kind_icon' }, { 'label', 'label_description', gap = 1 }, { 'source_name' } },
      },
    },
  },

  snippets = { preset = 'luasnip' },
  signature = { enabled = false },
  fuzzy = { implementation = 'lua' },

  sources = {
    -- Dynamically picking providers by treesitter node/filetype
    default = function()
      local success, node = pcall(vim.treesitter.get_node)
      if success and node and vim.tbl_contains({ 'comment', 'line_comment', 'block_comment' }, node:type()) then
        return { 'buffer' }
      elseif vim.bo.filetype == 'lua' then
        return { 'lsp', 'path' }
      else
        return { 'lsp', 'path', 'snippets', 'buffer' }
      end
    end,

    providers = {
      buffer = {
        -- Make buffer compeletions appear at the end.
        score_offset = -100,
        enabled = function()
          -- Filetypes for which buffer completions are enabled; add filetypes to extend:
          local enabled_filetypes = { 'markdown', 'text' }
          local filetype = vim.bo.filetype
          return vim.tbl_contains(enabled_filetypes, filetype)
        end,
      },
      snippets = { max_items = 1, score_offset = 100 },
      -- lsp = { max_items = 4 },
    },
    -- End providers
  },
  -- End sources
})
