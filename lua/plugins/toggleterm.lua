return {
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    cmd = {
      "ToggleTerm",
      "ToggleTermToggleAll",
      "ToggleTermSendCurrentLine",
      "ToggleTermSendVisualLines",
      "ToggleTermSendVisualSelection",
    },
    keys = {
      { "<Leader>T", desc = "Terminals (toggleterm)" },

      -- Yleisterminaalit numeroilla 1-9
      { "<Leader>T1", "<cmd>1ToggleTerm direction=horizontal<cr>", desc = "Terminal 1" },
      { "<Leader>T2", "<cmd>2ToggleTerm direction=horizontal<cr>", desc = "Terminal 2" },
      { "<Leader>T3", "<cmd>3ToggleTerm direction=horizontal<cr>", desc = "Terminal 3" },
      { "<Leader>T4", "<cmd>4ToggleTerm direction=horizontal<cr>", desc = "Terminal 4" },
      { "<Leader>T5", "<cmd>5ToggleTerm direction=horizontal<cr>", desc = "Terminal 5" },
      { "<Leader>T6", "<cmd>6ToggleTerm direction=horizontal<cr>", desc = "Terminal 6" },
      { "<Leader>T7", "<cmd>7ToggleTerm direction=horizontal<cr>", desc = "Terminal 7" },
      { "<Leader>T8", "<cmd>8ToggleTerm direction=horizontal<cr>", desc = "Terminal 8" },
      { "<Leader>T9", "<cmd>9ToggleTerm direction=horizontal<cr>", desc = "Terminal 9" },

      -- Suunnatut terminaalit
      { "<Leader>Tf", "<cmd>ToggleTerm direction=float<cr>", desc = "Floating terminal" },
      { "<Leader>Tv", "<cmd>ToggleTerm direction=vertical size=80<cr>", desc = "Vertical terminal" },
      { "<Leader>Th", "<cmd>ToggleTerm direction=horizontal<cr>", desc = "Horizontal terminal" },
      { "<Leader>Ta", "<cmd>ToggleTermToggleAll<cr>", desc = "Toggle all terminals" },
    },
    opts = {
      size = function(term)
        if term.direction == "horizontal" then
          return 10
        elseif term.direction == "vertical" then
          return vim.o.columns * 0.4
        end
      end,
      open_mapping = [[<C-\>]],
      shade_terminals = true,
      shading_factor = 2,
      start_in_insert = false,
      insert_mappings = true,
      terminal_mappings = true,
      persist_size = true,
      persist_mode = true,
      direction = "horizontal",
      close_on_exit = false,
      hide_numbers = true,
      shell = vim.o.shell,
      auto_scroll = true,
      float_opts = {
        border = "curved",
        winblend = 0,
      },
      winbar = {
        enabled = true,
        name_formatter = function(term) return term.name or ("Terminal " .. term.id) end,
      },
    },
    config = function(_, opts)
      require("toggleterm").setup(opts)

      -- Helpompi navigointi terminaali-tilasta ulos ja ikkunoiden välillä
      function _G.set_terminal_keymaps()
        local map_opts = { buffer = 0 }
        vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], map_opts)
        vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], map_opts)
        vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], map_opts)
        vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], map_opts)
        vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], map_opts)
      end

      vim.cmd "autocmd! TermOpen term://*toggleterm#* lua set_terminal_keymaps()"
    end,
  },
}
