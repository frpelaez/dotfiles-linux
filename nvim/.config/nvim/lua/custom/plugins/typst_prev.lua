local typst_jobs = {}

local function is_file(path) return vim.fn.filereadable(path) == 1 end

local function find_main(filepath)
  local file_dir = vim.fs.dirname(filepath)
  local project_root = vim.fs.root(filepath, { '.git', 'typst.toml' })

  -- Without a project marker, use the current directory only if it contains
  -- the file. Otherwise, a nearby main.typ defines the project boundary.
  if not project_root then
    local cwd = vim.fn.getcwd()
    if vim.startswith(filepath, cwd .. '/') then project_root = cwd end
  end

  if filepath:match '/main%.typ$' then return filepath, project_root or file_dir end

  local ancestor_main = vim.fs.find('main.typ', {
    path = file_dir,
    upward = true,
    stop = project_root and vim.fs.dirname(project_root) or nil,
    type = 'file',
  })[1]
  if ancestor_main then return ancestor_main, project_root or vim.fs.dirname(ancestor_main) end

  if not project_root then return nil end

  -- The common layouts are root/main.typ and root/src/main.typ. Search the
  -- remaining tree for other layouts, but reject ambiguous matches.
  for _, relative_path in ipairs { 'main.typ', 'src/main.typ' } do
    local candidate = vim.fs.joinpath(project_root, relative_path)
    if is_file(candidate) then return candidate, project_root end
  end

  local matches = vim.fs.find('main.typ', {
    path = project_root,
    type = 'file',
    limit = 2,
  })
  if #matches > 1 then return nil, project_root, 'Multiple main.typ files found in ' .. project_root end
  return matches[1], project_root
end

local function toggle_typst_preview()
  local filepath = vim.api.nvim_buf_get_name(0)
  if not filepath:match '%.typ$' then
    vim.notify('Current file is not a Typst file (.typ)', vim.log.levels.WARN)
    return
  end

  local main_path, project_root, err = find_main(filepath)
  if not main_path then
    vim.notify((err or 'Could not find main.typ for ') .. filepath, vim.log.levels.ERROR)
    return
  end

  if typst_jobs[main_path] then
    local job_id = typst_jobs[main_path]
    typst_jobs[main_path] = nil
    vim.fn.jobstop(job_id)
    vim.notify('typst watch stopped for ' .. main_path, vim.log.levels.INFO)
    return
  end

  local pdf_path = vim.fs.joinpath(project_root, 'main.pdf')
  local job_id = vim.fn.jobstart({ 'typst', 'watch', main_path, pdf_path, '--root', project_root, '--open', '/usr/bin/zathura' }, {
    cwd = project_root,
    on_stderr = function(_, data)
      for _, line in ipairs(data or {}) do
        if line ~= '' and line:lower():match 'error' then vim.schedule(function() vim.notify('Typst: ' .. line, vim.log.levels.ERROR) end) end
      end
    end,
    on_exit = function(id, code)
      if typst_jobs[main_path] ~= id then return end
      typst_jobs[main_path] = nil
      if code ~= 0 then vim.schedule(function() vim.notify("Process 'typst watch' finished unexpectedly", vim.log.levels.ERROR) end) end
    end,
  })

  if job_id <= 0 then
    vim.notify("Error launching 'typst watch'", vim.log.levels.ERROR)
    return
  end

  typst_jobs[main_path] = job_id
  vim.notify('typst watch started for ' .. main_path, vim.log.levels.INFO)
end

vim.api.nvim_create_user_command('ToggleTypstPreview', toggle_typst_preview, {
  desc = 'Toggle typst watch and open the compiled PDF with zathura',
})
