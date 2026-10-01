vim.pack.add({ _G.gh('luukvbaal/statuscol.nvim') })

local builtin = require('statuscol.builtin')

require('statuscol').setup({
  setopt = true,
  relculright = true,
  segments = {
    { text = { builtin.lnumfunc }, click = 'v:lua.ScLa' },
    { text = { ' ', '%s' }, click = 'v:lua.ScSa' },
    { text = { builtin.foldfunc, ' ' }, click = 'v:lua.ScFa' },
  },
})
