local M = {
	"DrKJeff16/project.nvim",
	cond = vim.fn.executable("fd") == 1 or vim.fn.executable("fdfind") == 1,
	config = function()
		require("project").setup({
			patterns = { ".git", "_darcs", ".hg", ".bzr", ".svn" },
		})
	end,
}

return M
