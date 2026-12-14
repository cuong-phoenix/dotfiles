local M = {}
local function find_template(filepath, filetype)
  local dir = vim.fs.dirname(filepath)
  local extension = vim.fn.fnamemodify(filepath, ":e")

  while dir do
    -- 1. Single-file shorthand: .template.md OR .template
    local shorthand = vim.fs.joinpath(dir, ".template." .. extension)
    if vim.fn.filereadable(shorthand) == 1 then return shorthand end

    shorthand = vim.fs.joinpath(dir, ".template")
    if vim.fn.filereadable(shorthand) == 1 then return shorthand end

    -- 2. Multi-template directory: .template/
    local template_dir = vim.fs.joinpath(dir, ".template")

    local specific = vim.fs.joinpath(template_dir, filetype .. ".snippets")
    if vim.fn.filereadable(specific) == 1 then return specific end

    local fallback = vim.fs.joinpath(template_dir, "default.snippets")
    if vim.fn.filereadable(fallback) == 1 then return fallback end

    -- 3. Continue searching parent directories.
    local parent = vim.fs.dirname(dir)
    if parent == dir then break end
    dir = parent
  end
end
local function render_template(filepath, body)
  local filename = vim.fn.fnamemodify(filepath, ":t:r")

  local timestamp = vim.fn.strptime("%Y-%m-%d", filename)
  local valid_date = timestamp ~= 0

  local vars = {
    DATE_TODAY = function() return os.date "%Y-%m-%d" end,
    DATE_DATETIME = function() return os.date "%Y-%m-%d %H:%M" end,
    DATE_YEAR = function() return os.date "%Y" end,
    DATE_MONTH = function() return os.date "%m" end,
    DATE_DAY = function() return os.date "%d" end,
    DATE_WEEKDAY = function() return os.date "%A" end,

    FILE_NAME = function() return filename end,
    FILE_DATE = function() return valid_date and os.date("%Y-%m-%d", timestamp) or filename end,
    FILE_WEEKDAY = function() return valid_date and os.date("%A", timestamp) or "" end,
  }

  -- Resolve environment variables.
  body = body:gsub("%$([%w_]+)", function(name)
    local value = vars[name]
    return value and value() or "$" .. name
  end)

  -- Replace placeholders with their default text.
  body = body:gsub("%${%d+:([^}]*)}", "%1")

  -- Remove remaining tabstops.
  body = body:gsub("%${%d+}", "")
  body = body:gsub("%$%d+", "")

  return body
end

function M.apply_file(filepath)
  if vim.fn.filereadable(filepath) ~= 1 then return end

  -- Only apply to empty files.
  local existing = vim.fn.readfile(filepath)
  if #existing > 1 or (existing[1] or "") ~= "" then return end

  local filetype = vim.filetype.match {
    filename = filepath,
  }

  if not filetype or filetype == "" then return end

  local template = find_template(filepath, filetype)
  if not template then return end

  local body = table.concat(vim.fn.readfile(template), "\n")
  local rendered = render_template(filepath, body)

  vim.fn.writefile(vim.split(rendered, "\n", { plain = true }), filepath)
end
function M.setup()
  local events = require "neo-tree.events"

  events.subscribe {
    event = events.FILE_ADDED,
    handler = function(path)
      vim.schedule(function() M.apply_file(path) end)
    end,
  }
end

return M
