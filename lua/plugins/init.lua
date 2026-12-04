return {
	{ "nvim-lua/plenary.nvim", lazy = true }, -- loaded by plugins that use it
	{ import = "plugins.completion" },
	{ import = "plugins.editor" },
	{ import = "plugins.language" },
	{ import = "plugins.navigation" },
	{ import = "plugins.ui" },
	{ import = "plugins.git" },
}
