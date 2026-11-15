--
--
-- https://github.com/Dead-Shrimp-Studio/gdshader-lsp-cpp
--
---@type vim.lsp.Config
return {
  cmd = { vim.fn.expand('$HOME/bin/gdshader_lsp_release_linux'), '--stdio' },
  filetypes = { 'gdshader', 'gdshaderinc' },
  root_markers = { 'project.godot', '.git' },
}
