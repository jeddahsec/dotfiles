return {
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local ts = require('nvim-treesitter')

    local languages = {
      'html', 'css', 'python', 'javascript', 'typescript', 'tsx',
      'json', 'lua', 'vim', 'vimdoc', 'query', 'regex',
      'markdown', 'markdown_inline', 'bash',
    }

    ts.install(languages)

    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        if pcall(vim.treesitter.start, args.buf) then
          if vim.bo[args.buf].filetype ~= 'yaml' then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end
      end,
    })
  end,
}