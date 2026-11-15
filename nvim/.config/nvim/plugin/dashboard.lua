vim.pack.add({ _G.gh('goolord/alpha-nvim') })

local alpha = require('alpha')
local dashboard = require('alpha.themes.dashboard')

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
  dashboard.button('q', '󰅚  Quit NVIM', ':qa<CR>'),
}

-- Set Footer
local fortune = require('alpha.fortune')
dashboard.section.footer.val = fortune()

-- Setup
alpha.setup(dashboard.config)

-- Disable folding on alpha buffer
vim.cmd([[autocmd FileType alpha setlocal nofoldenable]])

-- Disable mini.indentscope on alpha buffer
local f = function(args) vim.b[args.buf].minianimate_disable = true end
vim.api.nvim_create_autocmd('FileType', { pattern = 'alpha', callback = f })
