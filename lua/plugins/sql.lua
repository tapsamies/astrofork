-- sqlfluff PostgreSQL-murteella. astrocommunity.pack.sql rekisteröi sqlfluffin ilman argumentteja,
-- jolloin murre on ANSI ja esim. `::`-castit, RETURNING ja $$-quotatut funktiot näkyvät virheinä.
-- HUOM: --dialect ohittaa myös projektin .sqlfluff-tiedoston murreasetuksen.
local extra_args = { "--dialect", "postgres" }

return {
  "jay-babu/mason-null-ls.nvim",
  opts = function(_, opts)
    opts.handlers = opts.handlers or {}
    opts.handlers.sqlfluff = function()
      local null_ls = require "null-ls"
      null_ls.register(null_ls.builtins.diagnostics.sqlfluff.with { extra_args = extra_args })
      null_ls.register(null_ls.builtins.formatting.sqlfluff.with { extra_args = extra_args })
    end
  end,
}
