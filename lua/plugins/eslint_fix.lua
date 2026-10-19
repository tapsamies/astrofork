return {
  {
    "AstroNvim/astrolsp",
    opts = function()
      vim.api.nvim_create_autocmd("BufWritePre", {
        pattern = { "*.js", "*.jsx", "*.ts", "*.tsx" },
        callback = function()
          print "ESLINT FIX HOOK"
          vim.cmd "LspEslintFixAll"
        end,
      })
    end,
  },
}
