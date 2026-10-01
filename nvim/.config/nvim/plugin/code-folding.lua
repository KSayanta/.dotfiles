vim.pack.add({
  { src = _G.gh('kevinhwang91/nvim-ufo') },
  { src = _G.gh('kevinhwang91/promise-async') },
})

local ftMap = {
  vim = 'indent',
  org = '',
  git = '',
  svelte = 'indent',
}

require('ufo').setup({
  open_fold_hl_timeout = 100,
  provider_selector = function(_, filetype, _) return ftMap[filetype] or { 'treesitter', 'indent' } end,
  preview = {
    win_config = {
      border = { '', '─', '', '', '', '─', '', '' },
      winhighlight = 'Normal:Folded',
      winblend = 0,
    },
    mappings = {
      scrollB = '<C-b>',
      scrollF = '<C-f>',
      scrollU = '<C-u>',
      scrollD = '<C-d>',
      jumpTop = 'gg',
      jumpBot = 'G',
    },
  },
})
