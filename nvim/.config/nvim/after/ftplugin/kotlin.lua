require('optional.debug')

vim.pack.add({ _G.gh('AlexandrosAlexiou/kotlin.nvim') })

require('kotlin').setup({
  root_markers = { 'build.gradle', 'build.gradle.kts', 'gradlew', 'settings.gradle', 'settings.gradle.kts', 'gradlew', '.git' },
  jdk_for_symbol_resolution = nil, -- Auto-detect from project
  build_tool = 'gradle',
  jvm_args = { '-Xmx4g' }, -- useful for large projects
  code_lens = { enabled = true },
})

-- Project-specific Kotlin LSP configuration:
-- Create a .kotlin-lsp.lua file in your project root:
--
-- return {
--   -- This project targets JDK 21
--   jdk_for_symbol_resolution = '/Library/Java/JavaVirtualMachines/jdk-21.jdk/Contents/Home',
--
--   -- Override inlay hints for this project
--   inlay_hints = {
--     enabled = false, -- Disable inlay hints for this specific project
--   },
--
--   -- Project-specific JVM args
--   jvm_args = {
--     '-Xmx2g', -- Less memory for smaller project
--   },
-- }
