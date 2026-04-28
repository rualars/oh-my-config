return {
	"folke/snacks.nvim",
	keys = {
		{ "<C-`>", function() Snacks.terminal.toggle() end, desc = "Toggle Terminal", mode = { "n", "t" } },
	},
	opts = {
		dashboard = {
			preset = {
				header = "",
				sections = {
					{ section = "keys", gap = 1, padding = 1 },
					{ section = "startup" },
				},
			},
		},
		picker = {
			sources = {
				explorer = {
					hidden = true,
					ignored = true,
					win = {
						list = {
							keys = {
								["<BS>"] = false,
								["."] = false,
							},
						},
					},
				},
			},
		},
	},
}
