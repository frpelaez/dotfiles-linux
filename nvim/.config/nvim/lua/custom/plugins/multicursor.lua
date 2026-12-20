local M = {}

local mc_ns = vim.api.nvim_create_namespace 'nvim.multicursor'

function M.add_cursor_in_direction(direction)
  local buf = vim.api.nvim_get_current_buf()
  local main_row, main_col = unpack(vim.api.nvim_win_get_cursor(0))
  local target_row = main_row - 1 -- extmarks usan filas desde 0

  for _, mark in ipairs(vim.api.nvim_buf_get_extmarks(buf, mc_ns, 0, -1, {})) do
    local row = mark[2]
    if (direction > 0 and row > target_row) or (direction < 0 and row < target_row) then target_row = row end
  end

  target_row = target_row + direction
  if target_row < 0 or target_row >= vim.api.nvim_buf_line_count(buf) then return end

  local line = vim.api.nvim_buf_get_lines(buf, target_row, target_row + 1, true)[1]
  local col = math.min(main_col, #line)
  vim.api.nvim_buf_set_extmark(buf, mc_ns, target_row, col, {})
end

function M.clear()
  local buf = vim.api.nvim_get_current_buf()
  vim.api.nvim_buf_clear_namespace(buf, mc_ns, 0, -1)
end

return M
