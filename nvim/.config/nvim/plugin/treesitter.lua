vim.pack.add({
  { src = _G.gh('nvim-treesitter/nvim-treesitter'), version = 'main' },
  { src = _G.gh('romus204/tree-sitter-manager.nvim') },
})

local parsers = {
  'astro',
  'bash',
  'c',
  'css',
  'diff',
  'gdscript',
  'gdshader',
  'javascript',
  'json',
  'kotlin',
  'lua',
  'luadoc',
  'markdown',
  'markdown_inline',
  'query',
  'svelte',
  'typescript',
  'vim',
  'vimdoc',
  'zig',
}

require('nvim-treesitter.config').setup()

require('tree-sitter-manager').setup({
  ensure_installed = parsers,
})

vim.api.nvim_create_autocmd('FileType', {
  callback = function(args)
    local buf, filetype = args.buf, args.match
    local lang = vim.treesitter.language.get_lang(filetype)

    if not lang then return end
    if not vim.api.nvim_buf_is_valid(buf) then return end
    if not vim.treesitter.language.add(lang) then return end

    vim.treesitter.start(buf, lang)

    local has_indent_query = vim.treesitter.query.get(lang, 'indents') ~= nil

    if has_indent_query then vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
  end,
})
