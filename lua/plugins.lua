-- Minimal Neovim plugin setup (Habeeb Edition)
-- Uses lazy.nvim as plugin manager

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({

  -- 🌈 Theme
{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },

  -- 🌲 Treesitter
{
  "nvim-telescope/telescope.nvim",
  tag = "0.1.6",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    local builtin = require("telescope.builtin")

    vim.keymap.set("n", "<leader>ff", builtin.find_files, { desc = "Find Files" })
    vim.keymap.set("n", "<leader>fg", builtin.live_grep,  { desc = "Live Grep" })
    vim.keymap.set("n", "<leader>fb", builtin.buffers,    { desc = "Find Buffers" })
    vim.keymap.set("n", "<leader>fh", builtin.help_tags,  { desc = "Find Help" })
  end,
},
  -- 🗂 Oil.nvim – simple file explorer

{
  "stevearc/oil.nvim",
  lazy = false,
  dependencies = { "nvim-tree/nvim-web-devicons" },
  config = function()
    local ok, oil = pcall(require, "oil")
    if not ok then
      vim.notify("oil.nvim not available", vim.log.levels.WARN)
      return
    end

    oil.setup({
      view_options = { show_hidden = true },
      keymaps = {
        ["q"] = "actions.close",       -- close Oil
        ["<CR>"] = "actions.select",   -- open file
        ["<C-h>"] = "actions.parent",  -- go up directory
        ["<C-l>"] = "actions.select",  -- open file (alternative)
        ["s"] = { "actions.select", opts = { vertical = true }, desc = "Open in vertical split" },
        ["v"] = { "actions.select", opts = { horizontal = true }, desc = "Open in horizontal split" },
        -- Create new file/folder directly via Lua call
     

["<C-n>"] = {
  callback = function()
    -- Figure out which folder we're in
    local dir = require("oil").get_current_dir()
    if not dir then
      vim.notify("Not inside Oil or no directory detected", vim.log.levels.WARN)
      return
    end

    -- Ask user for file name
    local new_name = vim.fn.input("New file name: ", "", "file")
    if new_name == "" then
      vim.notify("Cancelled", vim.log.levels.INFO)
      return
    end

    -- Build the full path and create the file
    local path = dir .. new_name
    local fd = io.open(path, "w")
    if fd then
      fd:close()
      vim.notify("Created " .. path, vim.log.levels.INFO)
      -- Optionally open it right away
      vim.cmd("edit " .. vim.fn.fnameescape(path))
    else
      vim.notify("Failed to create " .. path, vim.log.levels.ERROR)
    end
  end,
  desc = "Create new file in current Oil directory",
},
},    
      
    })

    -- Open Oil with '-'
    vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
  end,
},
  -- 💻 ToggleTerm – floating terminal

{
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    local Terminal = require("toggleterm.terminal").Terminal

    require("toggleterm").setup({
      open_mapping = [[<C-\>]],
      direction = "horizontal",
      shade_terminals = false,
      start_in_insert = true,
      persist_mode = false,
      size = 12,
      float_opts = {
        border = "curved",
        winblend = 0,
      },
    })

    -- 🧠 Always open terminal in the directory of the current file
    function _G.smart_toggle_term()
      local current_dir = vim.fn.expand("%:p:h")
      if current_dir == "" then
        current_dir = vim.loop.cwd() -- fallback if no file is open
      end

      -- Create or reuse a terminal in that directory
      local term = Terminal:new({
        dir = current_dir,
        direction = "horizontal",
        close_on_exit = false,
      })

      term:toggle()
    end

    vim.api.nvim_set_keymap("n", "<C-\\>", "<cmd>lua smart_toggle_term()<CR>", { noremap = true, silent = true })
  end,
},
   -- 📊 Lualine – beautiful statusline
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      require("lualine").setup({
        options = {
          theme = "catppuccin",
          section_separators = "",
          component_separators = "",
        },
      })
    end,
  },

})

