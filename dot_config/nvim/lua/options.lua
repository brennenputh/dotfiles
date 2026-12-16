-- Allows neovim to access the system clipboard
vim.opt.clipboard = "unnamedplus"

-- The design and behavior of the completion popup
-- menuone = always show menu if there is a completion
-- fuzzy = fuzzy matching for completion text
-- noselect = don't default select a completion
vim.opt.completeopt = { "menuone", "fuzzy", "noselect" }

-- Ignore case in search patterns, except for certain situations
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Which modes the mouse is available in; nv = normal & visual
vim.opt.mouse = "nv"

-- Whether the tab line should be shown; 0 = never
vim.opt.showtabline = 0

-- Automatic indenting on enter
vim.opt.autoindent = true
vim.opt.smartindent = true

-- Force all splits to be below or right of the current window.
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Removes the swapfile
vim.opt.swapfile = false

-- Timeout on contiguous keystrokes
vim.opt.timeout = true
vim.opt.timeoutlen = 300 -- units: ms

-- Persistent undo on filesystem
vim.opt.undofile = true

-- Allows faster completion
vim.opt.updatetime = 300

-- Indentation
vim.opt.expandtab = true -- tabs -> spaces
vim.opt.shiftwidth = 2 -- the number of spaces inserted for each indentation
vim.opt.tabstop = 2 -- insert 2 spaces for a tab

-- Line numbering
vim.opt.number = true -- set numbered lines
vim.opt.relativenumber = true -- lines relative to cursor

-- Only have the last window in a column show a status line
vim.opt.laststatus = 3

-- Hide partial command in the last line of the screen
vim.opt.showcmd = false

-- Hide the line and column number of the cursor position (shown with lualine)
vim.opt.ruler = false

-- Always show the sign column, to prevent shifting text when signs show up
vim.opt.signcolumn = "yes"

-- Never wrap, except for certain filetypes.
vim.opt.wrap = false
vim.api.nvim_create_autocmd("FileType", {
	desc = "Enable word wrapping for specific text documents",
	pattern = { "markdown", "plaintex", "tex", "asciidoc", "typst" },
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
		vim.opt_local.breakindent = true
	end,
})

-- Padding around the cursor for context
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8

-- Show empty lines at the end of a buffer as ` ` {default `~`}
vim.opt.fillchars.eob = " "

-- Hide all the completion messages, e.g. "-- XXX completion (YYY)", "match 1 of 2", "The only match", "Pattern not found"
vim.opt.shortmess:append("c")

-- Keys allowed to move to the previous/next line when the beginning/end of line is reached
vim.opt.whichwrap:append("<,>,[,]")

-- This is a sequence of letters which describes how automatic formatting is to be done
vim.opt.formatoptions:remove({ "c", "r", "o" })

-- Wrap at breakat instead of end of buffer columns
vim.opt.linebreak = true

-- nvim-tree separators
