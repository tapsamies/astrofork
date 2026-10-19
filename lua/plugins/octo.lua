-- Octo (GitHub PR:t ja review-kommentit). Itse plugin tulee astrocommunity.git.octo-nvim:stä (community.lua).
-- Community-spec valitsee telescopen, jos se on asennettu; käytetään snacksia kuten muualla AstroNvimissa.
return {
  "pwntester/octo.nvim",
  opts = function(_, opts) opts.picker = "snacks" end,
}
