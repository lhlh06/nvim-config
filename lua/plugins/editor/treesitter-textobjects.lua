return {
	"nvim-treesitter/nvim-treesitter-textobjects",
	branch = "main",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	config = function()
		require("nvim-treesitter-textobjects").setup({
			select = { lookahead = false },
			move = { set_jumps = true },
		})

		local select = require("nvim-treesitter-textobjects.select")
		local move = require("nvim-treesitter-textobjects.move")

		local function map_object(key, capture, desc)
			vim.keymap.set({ "x", "o" }, key, function()
				select.select_textobject(capture, "textobjects")
			end, { desc = desc })
		end

		map_object("if", "@function.inner", "Inner function")
		map_object("af", "@function.outer", "Around function")
		map_object("ia", "@parameter.inner", "Inner parameter")
		map_object("aa", "@parameter.outer", "Around parameter")
		map_object("ic", "@class.inner", "Inner class")
		map_object("ac", "@class.outer", "Around class")
		map_object("iu", "@call.inner", "Call arguments")
		map_object("au", "@call.outer", "Around call")
		map_object("iv", "@assignment.rhs", "Assignment value")
		map_object("av", "@assignment.outer", "Around assignment")
		map_object("io", "@block.inner", "Inner block")
		map_object("ao", "@block.outer", "Around block")

		vim.keymap.set("n", "[f", function()
			move.goto_previous_start("@function.outer", "textobjects")
		end, { desc = "Previous function" })

		vim.keymap.set("n", "]f", function()
			move.goto_next_start("@function.outer", "textobjects")
		end, { desc = "Next function" })

		local function map_class_jump(key, jump, desc)
			vim.keymap.set("n", key, function()
				if vim.wo.diff then
					vim.cmd.normal({ vim.v.count1 .. key, bang = true })
					return
				end
				jump("@class.outer", "textobjects")
			end, { desc = desc })
		end

		map_class_jump("[c", move.goto_previous_start, "Previous class")
		map_class_jump("]c", move.goto_next_start, "Next class")
	end,
}
