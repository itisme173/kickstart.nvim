-- lua/custom/autocmds.lua -- this is my autocmds file that I can use to trigger specific options.
local grp = vim.api.nvim_create_augroup('custom_lang', { clear = true })

-- Base: spaces, 2-wide (common for web/Lua/infra), colorcolumn 100
vim.api.nvim_create_autocmd('FileType', {
  group = grp,
  pattern = { 'lua', 'javascript', 'typescript', 'tsx', 'jsx', 'json', 'jsonc', 'yaml', 'yml', 'html', 'css', 'scss', 'markdown', 'terraform', 'hcl', 'toml' },
  callback = function()
    vim.bo.expandtab = true
    vim.bo.shiftwidth = 2
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
    vim.wo.colorcolumn = '100'
  end,
})

-- Python 4-wide, 88 column
vim.api.nvim_create_autocmd('FileType', {
  group = grp,
  pattern = 'python*',
  callback = function()
    vim.bo.expandtab = true
    vim.bo.shiftwidth = 4
    vim.bo.tabstop = 4
    vim.bo.softtabstop = 4
    vim.wo.colorcolumn = '88'
  end,
})

-- Markdown prose: wrap and 80 column, hard-wrap optional
vim.api.nvim_create_autocmd('FileType', {
  group = grp,
  pattern = { 'markdown', 'gitcommit' },
  callback = function()
    vim.wo.wrap = true
    vim.wo.linebreak = true
    vim.bo.textwidth = 80 -- set to 0 if you don't want hard wrap
    vim.wo.colorcolumn = '80'
  end,
})

-- R scripts
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'r', 'rnoweb' },
  callback = function()
    vim.bo.expandtab = true
    vim.bo.shiftwidth = 2
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
    vim.wo.colorcolumn = '100'
  end,
})

-- R Markdown
vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'rmd', 'quarto' },
  callback = function()
    vim.bo.expandtab = true
    vim.bo.shiftwidth = 2
    vim.bo.tabstop = 2
    vim.bo.softtabstop = 2
    vim.wo.wrap = true
    vim.wo.linebreak = true
    vim.bo.textwidth = 80
    vim.wo.colorcolumn = '80'
  end,
})
