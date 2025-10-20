require("keymaps")
require("plugins")

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.scrolloff = 4
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.clipboard = "unnamedplus"
vim.opt.wrap = false

-- Universal transparency setup
vim.api.nvim_create_autocmd("VimEnter", {
  callback = function()
    vim.cmd([[
      hi Normal guibg=NONE ctermbg=NONE
      hi NormalNC guibg=NONE ctermbg=NONE
      hi NormalFloat guibg=NONE ctermbg=NONE
      hi FloatBorder guibg=NONE ctermbg=NONE
      hi SignColumn guibg=NONE ctermbg=NONE
      hi VertSplit guibg=NONE ctermbg=NONE
      hi StatusLine guibg=NONE ctermbg=NONE
      hi StatusLineNC guibg=NONE ctermbg=NONE
      hi EndOfBuffer guibg=NONE ctermbg=NONE
      hi Terminal guibg=NONE ctermbg=NONE
      hi TermNormal guibg=NONE ctermbg=NONE
      hi TermCursor guibg=NONE ctermbg=NONE
      hi TermCursorNC guibg=NONE ctermbg=NONE
    ]])
  end,
})

vim.keymap.set("n", "<leader>vm", ":e ~/.config/nvim/VIM_MOTIONS.md<CR>", { desc = "Open Vim motions reference" })

