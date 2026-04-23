return {
	"folke/snacks.nvim",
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
