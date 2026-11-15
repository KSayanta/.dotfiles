vim.pack.add({ _G.gh('luukvbaal/statuscol.nvim') })

local builtin = require('statuscol.builtin')

require('statuscol').setup({
  setopt = true,
  relculright = true,
  segments = {
    -- { sign = { name = { '.*' }, maxwidth = 1, colwidth = 1 }, click = 'v:lua.ScSa' },
    -- { text = { '%=%{v:relnum ? v:relnum : v:lnum}%=%s' }, click = 'v:lua.ScLa' },
    { text = { builtin.lnumfunc }, click = 'v:lua.ScLa' },
    { text = { ' ', '%s' }, click = 'v:lua.ScSa' },
    { text = { builtin.foldfunc, ' ' }, click = 'v:lua.ScFa' },
  },
})
