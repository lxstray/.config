-- sets
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.wrap = false
vim.opt.signcolumn = "yes"
vim.opt.shiftwidth = 2
vim.opt.winborder = "rounded"
vim.opt.laststatus = 3
vim.opt.showmode = false
vim.opt.fillchars = vim.opt.fillchars + { vert = " " }


-- pakcs
vim.pack.add({
	{ src = "https://github.com/vague2k/vague.nvim" },
	{ src = 'https://github.com/neovim/nvim-lspconfig' },
	{ src = "https://github.com/echasnovski/mini.pick" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/Saghen/blink.cmp" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },
	{ src = "https://github.com/nvim-telescope/telescope.nvim" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/nvim-neo-tree/neo-tree.nvim" },
	{ src = "https://github.com/MunifTanjim/nui.nvim" },
})

require "mini.pick".setup()
require "mason".setup()
require "oil".setup()
require("blink.cmp").setup({
	signature = { enabled = true },
	keymap = {
		["<C-y>"] = nil,
		["<Tab>"] = {
			"accept",
			"snippet_forward",
			"fallback",
		},
		["<S-Tab>"] = {
			"select_next",
			"snippet_backward",
			"fallback",
		},
	},
	appearance = {
	  use_nvim_cmp_as_default = true
	},
	completion = {
		documentation = { auto_show = true, auto_show_delay_ms = 500 },
		menu = {
			auto_show = true,
			draw = {
				treesitter = { "lsp" },
				columns = { { "kind_icon", "label", "label_description", gap = 1 }, { "kind" } },
			},
			winhighlight = "Normal:Normal,FloatBorder:FloatBorder,CursorLine:BlinkCmpMenuSelection,Search:None"
		},
	},
	fuzzy = { implementation = "lua" }, -- TODO: mb switch to rust fzf, check blink docs
})

local theme = require('lualine.themes.auto')
local modes = { 'normal', 'insert', 'visual', 'replace', 'command', 'inactive' }
for _, mode in pairs(modes) do
  if theme[mode] and theme[mode].c then
    theme[mode].c.bg = nil    
    theme[mode].c.fg = "#c6c6c6"
    theme[mode].b.fg = "#c6c6c6"
  end
end
theme.normal.a.bg = "#d183e8"
theme.normal.a.fg = "#080808"
require('lualine').setup({
      options = {
        theme = theme,
        component_separators = "",
        section_separators = {  left = "", right = ""},
	globalstatus = true,
      },

      sections = {
        lualine_a = {{'mode', separator = { left = '' }}},
        lualine_b = {'branch', 'diff', 'diagnostics'},
        lualine_c = {'filename'},
        lualine_x = {'encoding', 'filetype'},
	lualine_y = {'progress'},
	lualine_z = {{"location", separator = { right = "" }}}
      },
      inactive_sections = {
        lualine_a = {},
        lualine_b = {},
        lualine_c = {'filename'},
        lualine_x = {'location'},
        lualine_y = {},
        lualine_z = {}
      },
      tabline = {},
      winbar = {},
      inactive_winbar = {},
      extensions = {}
})

require("neo-tree").setup({
  filesystem = {
    window = {
      width = 30,  
    },
  },
})


-- remaps
vim.g.mapleader = " "
local map = vim.keymap.set
map('n', '<leader>lf', vim.lsp.buf.format)
map({ 'n', 'v' }, '<leader>y', '"+y')
map({ 'n', 'v' }, '<leader>d', '"+d')
map('n', '<leader>f', ":Pick files<CR>")
map('n', '<leader>e', ":Oil<CR>")
map('n', '<C-d>', '<C-d>zz')
map('n', '<C-u>', '<C-u>zz')

-- colors
require "vague".setup({ transparent = true })
vim.cmd("colorscheme vague")
vim.cmd(":hi statusline guibg=NONE")

-- lsp
vim.lsp.enable({ "lua_ls", "gopls", "omnisharp" })
