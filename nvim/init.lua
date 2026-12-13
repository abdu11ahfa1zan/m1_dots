local groups = { "Normal", "NormalNC", "NormalFloat", "SignColumn", "EndOfBuffer" }

local function clear_bg()
  for _, g in ipairs(groups) do
    vim.api.nvim_set_hl(0, g, { bg = "none" })
  end
end

clear_bg()
-- re-apply after any colorscheme change, since themes reset it
vim.api.nvim_create_autocmd("ColorScheme", { callback = clear_bg })

vim.cmd.colorscheme("mono")
