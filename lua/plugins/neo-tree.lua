return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      filtered_items = {
        visible = true, -- TÄRKEIN: älä piilota mitään oletuksena
        hide_dotfiles = false, -- näytä .tiedostot
        hide_gitignored = false, -- näytä .gitignore-tiedostot
        hide_ignored = false, -- näytä .*ignore-tiedostot
        hide_hidden = false, -- näytä hidden-tiedostot (Windows/Unix)
        check_gitignore_in_search = false,
        hide_by_name = {
          -- Esim. voit silti piilottaa halutessasi:
          -- ".DS_Store",
        },
        never_show = {
          -- Voit pakottaa joitain aina piiloon
          -- ".git",
        },
      },
    },
  },
}
