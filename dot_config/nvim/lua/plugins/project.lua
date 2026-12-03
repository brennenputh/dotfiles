local M = {
	"ahmedkhalf/project.nvim",
	config = function()
		require("project_nvim").setup({
			patterns = { ".git", "_darcs", ".hg", ".bzr", ".svn" },
		})
	end,
}

return M
