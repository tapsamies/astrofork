return {
  {
    "AstroNvim/astrocore",
    opts = {
      mappings = {
        n = {
          ["<leader>fJ"] = {
            function()
              require("telescope.builtin").live_grep {
                additional_args = function() return { "-g", "*.ts" } end,
              }
            end,
            desc = "Grep only TS files",
          },
        },
      },
      vim.api.nvim_set_keymap("n", "<S-Tab>", ":bprev<CR>", { noremap = true }),
      vim.api.nvim_set_keymap("n", "<Tab>", ":bnext<CR>", { noremap = true }),
    },
  },
}
