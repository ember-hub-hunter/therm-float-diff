local M = {}
function M.diff_logs(a, b, quiet)
  local cmd = string.format("diff -u <(zcat %q) <(zcat %q)", a, b)
  local out = vim.fn.systemlist({"bash", "-c", cmd})
  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, out)
  vim.api.nvim_open_win(buf, true, {relative="editor", width=76, height=18, row=2, col=2, border="single"})
  if not quiet then vim.notify("therm diff loaded") end
end
return M