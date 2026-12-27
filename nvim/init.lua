--- vim configuration
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.expandtab = true 
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2

vim.opt.pumheight = 20
vim.opt.pumblend = 10

--- enable recursive search for :find
vim.opt.path:append("**")

-- prevent :find from searching unneded directories
vim.opt.wildignore:append({
  "**/.git/**",
  "**/node_modules/**",
  "**/dist/**",
  "**/build/**",
  "**/target/**",
  "**/.venv/**",
})

--- autimatically run copen after grep search
vim.api.nvim_create_autocmd("QuickFixCmdPost", {
  pattern = { "grep", "grepadd" },
  callback = function()
    vim.cmd("copen")
  end,
})

--- theme setup
vim.cmd("colorscheme retrobox")

--- lsp setup
vim.lsp.config('*', {
  capabilities = {
    textDocument = {
      semanticTokens = {
        multilineTokenSupport = true,
      },
    },
  },
})

vim.lsp.config('clangd', {
  cmd = { 'clangd' },
  filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
  root_markers = { '.clangd', 'compile_commands.json', 'compile_flags.txt', '.git' },
})

vim.lsp.enable('clangd', {})

-- disable by default
-- call "lsp enable clangd" to enable
vim.lsp.enable('clangd', false)

--- aliases
-- grep alias
vim.api.nvim_create_user_command("G", function(opts)
  vim.cmd("silent grep! " .. opts.args)
end, { nargs = "+", complete = "file" })

--- keymaps
vim.keymap.set("i", "<C-Space>", "<C-x><C-o>")
