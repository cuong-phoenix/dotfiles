---@type LazySpec
return {
  "saghen/blink.cmp",
  dependencies = {
    'saghen/blink.lib',
  },
  build = function()
    -- build the fuzzy matcher, optionally add a timeout to `pwait(timeout_ms)`
    -- you can use `gb` in `:Lazy` to rebuild the plugin as needed
    require('blink.cmp').build():pwait()
  end,
  opts = {
    completion = {
      list = {
        selection = { preselect = true, auto_insert = false },
      },
    },
  },
}
