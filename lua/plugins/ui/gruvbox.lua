return {
	"ellisonleao/gruvbox.nvim",
	lazy = false,
	priority = 1000,
	opts = {},
	config = function(_, opts)
		require("gruvbox").setup(opts)
		vim.api.nvim_create_autocmd("ColorScheme", {
			group = vim.api.nvim_create_augroup("UserGruvbox", { clear = true }),
			pattern = "gruvbox",
			callback = function()
				vim.api.nvim_set_hl(0, "@lsp.mod.mutable.rust", { underline = true })
			end,
		})
		vim.cmd.colorscheme("gruvbox")
	end,
}
