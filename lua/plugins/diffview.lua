-- Diffview keymaps. The plugin itself comes from astrocommunity.git.diffview-nvim (community.lua).
local function toggle(cmd)
  return function()
    if require("diffview.lib").get_current_view() then
      vim.cmd "DiffviewClose"
    else
      vim.cmd(cmd)
    end
  end
end

return {
  "sindrets/diffview.nvim",
  keys = {
    -- Whole branch vs. merge-base with origin's default branch (origin/HEAD -> origin/dev), like a PR
    { "<Leader>gD", toggle "DiffviewOpen origin/HEAD...HEAD", desc = "Diffview branch vs origin (PR)" },
    -- Uncommitted changes (working tree + index)
    { "<Leader>gv", toggle "DiffviewOpen", desc = "Diffview uncommitted changes" },
    { "<Leader>gh", "<Cmd>DiffviewFileHistory %<CR>", desc = "Diffview current file history" },
    { "<Leader>gH", "<Cmd>DiffviewFileHistory<CR>", desc = "Diffview repo history" },
    { "<Leader>gh", ":DiffviewFileHistory<CR>", mode = "x", desc = "Diffview history of selection" },
  },
}
