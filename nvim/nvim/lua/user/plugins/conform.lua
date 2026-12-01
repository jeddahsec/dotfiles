return {
  'stevearc/conform.nvim',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      '<leader>mp',
      function()
        require('conform').format({ async = true, lsp_format = 'fallback' })
      end,
      mode = 'n',
      desc = 'Format buffer (Conform)',
    },
  },
  opts = {
    formatters_by_ft = {
      php = { 'pint' },
      javascript = { 'prettier' },
      javascriptreact = { 'prettier' },
      typescript = { 'prettier' },
      typescriptreact = { 'prettier' },
      vue = { 'prettier' },
      css = { 'prettier' },
      html = { 'prettier' },
      json = { 'prettier' },
      markdown = { 'prettier' },
      lua = { 'stylua' },
      python = { 'isort', 'black' },
    },
    formatters = {
      prettier = {
        -- بدون require_cwd حتى يعمل في أي مجلد
        prepend_args = {
          '--tab-width', '2',
          '--single-quote',
          '--semi',
        },
      },
    },
    format_on_save = function(bufnr)
      if vim.g.disable_autoformat or vim.b[bufnr].disable_autoformat then
        return
      end
      return {
        timeout_ms = 2000,
        lsp_format = 'fallback',
      }
    end,
  },
  init = function()
    vim.api.nvim_create_user_command('FormatDisable', function(args)
      if args.bang then
        vim.b.disable_autoformat = true
      else
        vim.g.disable_autoformat = true
      end
    end, { desc = 'Disable autoformat-on-save', bang = true })

    vim.api.nvim_create_user_command('FormatEnable', function()
      vim.b.disable_autoformat = false
      vim.g.disable_autoformat = false
    end, { desc = 'Re-enable autoformat-on-save' })
  end,
}