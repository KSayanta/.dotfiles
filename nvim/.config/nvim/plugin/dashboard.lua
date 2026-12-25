vim.pack.add({ _G.gh('goolord/alpha-nvim') })

local alpha = require('alpha')
local dashboard = require('alpha.themes.dashboard')
local fortune = require('alpha.fortune')
-- local time = os.date('%H:%M')
local v = vim.version()
local version = 'v' .. v.major .. '.' .. v.minor .. '.' .. v.patch

-- Set Header
dashboard.section.header.val = {
  '                                                     ',
  '                                                     ',
  '        ███╗   ██╗ ██╗   ██╗ ██╗ ███╗   ███╗         ',
  '        ████╗  ██║ ██║   ██║ ██║ ████╗ ████║         ',
  '        ██╔██╗ ██║ ██║   ██║ ██║ ██╔████╔██║         ',
  '        ██║╚██╗██║ ╚██╗ ██╔╝ ██║ ██║╚██╔╝██║         ',
  '        ██║ ╚████║  ╚████╔╝  ██║ ██║ ╚═╝ ██║         ',
  '        ╚═╝  ╚═══╝   ╚═══╝   ╚═╝ ╚═╝     ╚═╝         ',
  '                                                     ',
  '                     ' .. version .. '               ',
}

-- Set Buttons
dashboard.section.buttons.val = {
  dashboard.button('e', '  New file', ':ene <BAR> startinsert <CR>'),
  dashboard.button('r', '  Restore session', ':AutoSession search<CR>'),
  dashboard.button('q', '󰅚  Quit NVIM', ':qa<CR>'),
}

-- Set Footer
dashboard.section.footer.val = fortune()

-- Setup
alpha.setup(dashboard.config)

-- Disable folding on alpha buffer
vim.cmd([[autocmd FileType alpha setlocal nofoldenable]])
