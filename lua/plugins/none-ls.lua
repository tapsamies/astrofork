---@type LazySpec
return {
  "nvimtools/none-ls.nvim",
  opts = function(_, opts)
    -- opts variable is the default configuration table for the setup function call
    -- local null_ls = require "null-ls" -- poista kommentti kun lisäät lähteitä alle

    -- Check supported formatters and linters
    -- https://github.com/nvimtools/none-ls.nvim/tree/main/lua/null-ls/builtins/formatting
    -- https://github.com/nvimtools/none-ls.nvim/tree/main/lua/null-ls/builtins/diagnostics

    -- HUOM: eslint/eslint_d -builtinit on POISTETTU none-ls.nvim:stä (siirretty
    -- erilliseen `none-ls-extras.nvim`-pluginiin). Niihin viittaaminen täällä
    -- palauttaa hiljaisesti `nil` eikä rekisteröi mitään.
    -- ESLintin ajaa tässä konffissa `eslint` LSP-serveri (mason: eslint-lsp),
    -- ks. `lua/plugins/eslint.lua`.
    --
    -- Mason-asennetut lintterit/formatterit (prettierd, selene, stylua, clang_format...)
    -- rekisteröityvät automaattisesti mason-null-ls:n kautta, niitä ei tarvitse listata.

    -- Only insert new sources, do not replace the existing ones
    -- (If you wish to replace, use `opts.sources = {}` instead of the `list_insert_unique` function)
    opts.sources = require("astrocore").list_insert_unique(opts.sources, {
      -- Set a formatter
      -- null_ls.builtins.formatting.stylua,
      -- null_ls.builtins.formatting.prettier,
    })
  end,
}
