return {
	"akinsho/bufferline.nvim",
	branch = "main",
	lazy = false,
	dependencies = { "nvim-tree/nvim-web-devicons" },
	keys = {
		{ "<leader>bs", ":BufferLinePick<CR>", desc = "Pick tab" },
		{ "]b", "<cmd>BufferLineCycleNext<cr>", desc = "Next tab" },
		{ "[b", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous tab" },
		{ "<leader>bX", "<cmd>BufferLineCloseOthers<CR>", desc = "Close other tabs" },
	},
	-- version = "*",
	opts = {
		options = {
			mode = "tabs",
			-- numbers = "ordinal",
			indicator = { style = "underline" },
			diagnostics = "nvim_lsp",
			diagnostics_indicator = function(count, level, diagnostics_dict, context)
				local s = " "
				for e, n in pairs(diagnostics_dict) do
					local sym = e == "error" and " " or (e == "warning" and " " or "")
					if sym == "" then
						s = s
					else
						s = s .. sym .. n
					end
				end
				return s
			end,
			separator_style = "slant",
			offsets = {
				{
					filetype = "NvimTree",
					text = "File Explorer",
					text_align = "left",
					separator = true,
				},
			},
		},
	},
}
