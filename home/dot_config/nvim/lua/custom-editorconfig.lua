require("editorconfig").properties.render_markdown = function(bufnr, val)
  local ok, render_markdown = pcall(require, "render-markdown")
  if not ok then return end

  if val == "false" then
    vim.api.nvim_buf_call(bufnr, function() render_markdown.disable() end)
  elseif val == "true" then
    vim.api.nvim_buf_call(bufnr, function() render_markdown.enable() end)
  end
end
