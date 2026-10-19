return {
  {
    "nvim-neotest/neotest",
    dependencies = {
      "nvim-neotest/nvim-nio",
      "nvim-lua/plenary.nvim",
      "antoinemadec/FixCursorHold.nvim",
      "nvim-treesitter/nvim-treesitter",
      "nvim-neotest/neotest-jest",
    },
    cmd = { "Neotest" },
    keys = {
      { "<Leader>kt", function() require("neotest").run.run() end, desc = "Run nearest test" },
      { "<Leader>kf", function() require("neotest").run.run(vim.fn.expand "%") end, desc = "Run file tests" },
      { "<Leader>ka", function() require("neotest").run.run(vim.fn.getcwd()) end, desc = "Run all tests" },
      { "<Leader>kl", function() require("neotest").run.run_last() end, desc = "Run last test" },
      { "<Leader>ks", function() require("neotest").summary.toggle() end, desc = "Toggle summary" },
      { "<Leader>ko", function() require("neotest").output.open { enter = true } end, desc = "Show output" },
      { "<Leader>kO", function() require("neotest").output_panel.toggle() end, desc = "Toggle output panel" },
      { "<Leader>kS", function() require("neotest").run.stop() end, desc = "Stop test" },
      { "<Leader>kd", function() require("neotest").run.run { strategy = "dap" } end, desc = "Debug nearest test" },
    },
    config = function()
      local neotest_ns = vim.api.nvim_create_namespace "neotest"
      vim.diagnostic.config({
        virtual_text = {
          format = function(diagnostic)
            local message = diagnostic.message:gsub("\n", " "):gsub("\t", " "):gsub("%s+", " "):gsub("^%s+", "")
            return message
          end,
        },
      }, neotest_ns)
      local original_notify = vim.notify
      vim.notify = vim.schedule_wrap(function(...) original_notify(...) end)
      require("neotest").setup {
        adapters = {
          require "neotest-jest" {
            jestCommand = function()
              local jest_bin = vim.fn.findfile("node_modules/jest/bin/jest.js", ".;")
              if jest_bin == "" then return "npx jest " end
              return "node " .. vim.fn.fnamemodify(jest_bin, ":p") .. " "
            end,
            jestArguments = function(defaultArguments, context)
              -- Suodata pois mahdolliset --testPathPattern(s)-flagit, jotka aiheuttavat
              -- tuplaajojen ongelman (esim. polku mätsää myös container/modules/-buildin)
              local args = {}
              local skip_next = false
              for _, arg in ipairs(defaultArguments) do
                if skip_next then
                  skip_next = false
                elseif arg == "--testPathPattern" or arg == "--testPathPatterns" then
                  skip_next = true
                else
                  table.insert(args, arg)
                end
              end

              -- Lisää tiedostopolku positionaaliargumenttina alkuun, regex-escapattuna
              -- (täsmälleen kuten VS Code Run-nappi tekee)
              if context and context.file then
                local escaped = context.file:gsub("([%.%\\%+%*%?%[%]%(%)%{%}%^%$%|])", "\\%1")
                table.insert(args, 1, escaped)
              end

              -- Pakota sarjallinen ajo ja siisti exit
              table.insert(args, "--runInBand")
              table.insert(args, "--forceExit")

              return args
            end,
            jestConfigFile = function(file)
              local config = vim.fn.findfile("jest.config.ts", vim.fn.fnamemodify(file, ":h") .. ";")
              if config == "" then config = vim.fn.findfile("jest.config.js", vim.fn.fnamemodify(file, ":h") .. ";") end
              if config == "" then return "jest.config.ts" end
              return vim.fn.fnamemodify(config, ":p")
            end,
            env = { CI = "true" },
            cwd = function(path)
              local root = vim.fn.findfile("node_modules/jest/bin/jest.js", vim.fn.fnamemodify(path, ":h") .. ";")
              if root ~= "" then return vim.fn.fnamemodify(root, ":h:h:h:h") end
              return vim.fn.getcwd()
            end,
            isTestFile = function(file_path)
              if not file_path then return false end
              return file_path:match "%.test%.[jt]sx?$" ~= nil or file_path:match "%.spec%.[jt]sx?$" ~= nil
            end,
          },
          -- Tulee astrocommunity.pack.go:sta. Paketti lisää adapterin opts.adapters-listaan,
          -- mutta tämä config-funktio rakentaa listan itse, joten se pitää lisätä tässä.
          require "neotest-golang" {},
        },
        running = {
          concurrent = false,
        },
      }
    end,
  },
}
