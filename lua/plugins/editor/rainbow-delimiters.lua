return {
	"HiPhish/rainbow-delimiters.nvim",
	enabled = false,
	event = { "BufReadPost", "BufNewFile" },
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	opts = {
		-- Use dedicated colors instead of sharing the theme's syntax palette.
		highlight = {
			"UserRainbowDelimiterRed",
			"UserRainbowDelimiterOrange",
			"UserRainbowDelimiterViolet",
			"UserRainbowDelimiterGray",
		},
		condition = function(bufnr)
			-- Keep special buffers and large files out of rainbow highlighting.
			return vim.bo[bufnr].buftype == ""
				and vim.bo[bufnr].filetype ~= "bigfile"
				and vim.api.nvim_buf_line_count(bufnr) <= 5000
		end,
	},
	config = function(_, opts)
		local function set_highlights()
			-- Muted, balanced tones for Gruvbox Dark, without function green or parameter blue.
			local colors = {
				UserRainbowDelimiterRed = "#b27d72",
				UserRainbowDelimiterOrange = "#b09368",
				UserRainbowDelimiterViolet = "#9a86a4",
				UserRainbowDelimiterGray = "#a29480",
			}
			for group, color in pairs(colors) do
				vim.api.nvim_set_hl(0, group, { fg = color })
			end
		end

		vim.api.nvim_create_autocmd("ColorScheme", {
			group = vim.api.nvim_create_augroup("UserRainbowDelimiters", { clear = true }),
			callback = set_highlights,
		})
		set_highlights()
		require("rainbow-delimiters.setup").setup(opts)
	end,
}
