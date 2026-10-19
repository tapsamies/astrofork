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
        -- Henkilökohtainen konffi haetaan kunkin repon/worktreen omasta juuresta. Kovakoodattu
        -- polku pääkloonin tiedostoon rikkoi worktreet: konffin pluginit ratkesivat pääkloonin
        -- node_modulesista ja projektin .eslintrc.json:n worktreen node_modulesista, jolloin
        -- ESLint kaatui virheeseen 'Plugin "@typescript-eslint" was conflicted'.
        -- Puuttuva tiedosto = ajetaan projektin omalla konffilla.
        -- HUOM: korvaa lspconfigin before_initin, joten sen workspaceFolder-asetus tehdään tässä itse.
        before_init = function(_, config)
          local root_dir = config.root_dir
          if not root_dir then return end
          config.settings = config.settings or {}
          config.settings.workspaceFolder = {
            uri = vim.uri_from_fname(root_dir),
            name = vim.fn.fnamemodify(root_dir, ":t"),
          }
          local personal = root_dir .. "/.eslintrc.personal.json"
          config.settings.options = config.settings.options or {}
          config.settings.options.overrideConfigFile = vim.uv.fs_stat(personal) and personal or nil
        end,
        settings = {
          -- Sääntökohtaiset ohitukset vain omassa editorissa (eivät mene gitiin tiimille).
          -- Tukee wildcardeja. severity: "off" | "info" | "warn" | "error" | "downgrade" | "upgrade"
          rulesCustomizations = {
            { rule = "@typescript-eslint/no-explicit-any", severity = "error" },
            { rule = "@typescript-eslint/no-floating-promises", severity = "error" },
            { rule = "@typescript-eslint/no-misused-promises", severity = "error" },
            { rule = "@typescript-eslint/no-unnecessary-condition", severity = "error" },
            { rule = "@typescript-eslint/no-unused-vars", severity = "error" },
            { rule = "@typescript-eslint/switch-exhaustiviness-check", severity = "error" },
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
