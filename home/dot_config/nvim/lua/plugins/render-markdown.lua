---@type LazySpec
return {
  "MeanderingProgrammer/render-markdown.nvim",
  dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
  ft = { "markdown" },
  specs = {
    "AstroNvim/astrocore",
    opts = {
      mappings = {
        n = {
          ["<Leader>rm"] = {
            function() require("render-markdown").toggle() end,
            desc = "Toggle render markdown",
          },
        },
      },
    },
  },
  ---@module 'render-markdown'
  ---@type render.md.UserConfig
  opts = {
    enabled = true,
    render_modes = true,
  },
}
