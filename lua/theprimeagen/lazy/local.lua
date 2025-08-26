local local_plugins = {
	{
		"harpoon",
		dir = "~/personal/harpoon",
		config = function()
			local mark = require("harpoon.mark")
			local ui = require("harpoon.ui")

			-- Add current file to Harpoon
			vim.keymap.set("n", "<leader>A", function()
				mark.add_file()
			end)
			vim.keymap.set("n", "<leader>a", function()
				mark.add_file()
			end)

			-- Toggle Harpoon quick menu
			vim.keymap.set("n", "<C-e>", function()
				ui.toggle_quick_menu()
			end)

			-- Jump to specific Harpoon files
			vim.keymap.set("n", "<C-h>", function()
				ui.nav_file(1)
			end)
			vim.keymap.set("n", "<C-j>", function()
				ui.nav_file(2)
			end)
			vim.keymap.set("n", "<C-k>", function()
				ui.nav_file(3)
			end)
			vim.keymap.set("n", "<C-l>", function()
				ui.nav_file(4)
			end)

			-- Replace files (optional, if you want)
			-- You can map these to other keys if needed
			-- vim.keymap.set("n", "<leader><C-h>", function()
			-- 	mark.get_marked_files()[1] = vim.api.nvim_buf_get_name(0)
			-- end)
			-- vim.keymap.set("n", "<leader><C-t>", function()
			-- 	mark.get_marked_files()[2] = vim.api.nvim_buf_get_name(0)
			-- end)
			-- vim.keymap.set("n", "<leader><C-n>", function()
			-- 	mark.get_marked_files()[3] = vim.api.nvim_buf_get_name(0)
			-- end)
			-- vim.keymap.set("n", "<leader><C-s>", function()
			-- 	mark.get_marked_files()[4] = vim.api.nvim_buf_get_name(0)
			-- end)
		end,
	},
}

return local_plugins
