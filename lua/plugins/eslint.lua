-- ESLint LSP:n (mason: eslint-lsp) asetukset.
--
-- HUOM: itse sääntöjä EI määritellä täällä vaan projektin `eslint.config.js` /
-- `.eslintrc.json` -tiedostossa. Täällä säädetään vain miten eslint ajetaan ja
-- miten sen tulokset näytetään *tässä* editorissa.
--
-- Miksi tämä on astrolsp:n `config`-taulussa eikä tiedostossa `~/.config/nvim/lsp/eslint.lua`:
-- rtp-järjestyksessä nvim-lspconfig tulee omien konffien jälkeen, ja koska merge on
-- `vim.tbl_deep_extend("force", ...)`, lspconfigin oletukset voittaisivat. astrolsp
-- kutsuu `vim.lsp.config()`, joka on korkeimmalla prioriteetilla.
--
-- Muutosten jälkeen: `:LspRestart eslint`

---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    config = {
      eslint = {
        settings = {
          -- Sääntökohtaiset ohitukset vain omassa editorissa (eivät mene gitiin tiimille).
          -- Tukee wildcardeja. severity: "off" | "info" | "warn" | "error" | "downgrade" | "upgrade"
          rulesCustomizations = {
            -- { rule = "no-console", severity = "off" },
            -- { rule = "@typescript-eslint/no-unused-vars", severity = "warn" },
            -- { rule = "@typescript-eslint/*", severity = "warn" },
            -- { rule = "*", severity = "warn" }, -- kaikki errorit varoituksiksi
          },

          -- "onType" (oletus) tai "onSave" jos isoissa repoissa tökkii
          run = "onType",

          -- Aja `eslint --fix` tallennuksessa. Pois päältä koska prettierd hoitaa
          -- jo formatoinnin none-ls:n kautta; päälle laitettuna nämä voivat tapella.
          -- codeActionOnSave = { enable = true, mode = "problems" },
        },
      },
    },
  },
}
