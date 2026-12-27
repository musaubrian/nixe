local function apply_theme()
  if vim.o.background == "light" then
    vim.cmd.colorscheme "default"

    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.api.nvim_set_hl(0, "Comment", { italic = true })
  else
    vim.cmd.colorscheme "simp"
  end
end

apply_theme()

local theme_group = vim.api.nvim_create_augroup("AutoTheme", { clear = true })

vim.api.nvim_create_autocmd("OptionSet", {
  group = theme_group,
  pattern = "background",
  callback = apply_theme,
})
