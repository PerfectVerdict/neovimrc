return {
	"chrisgrieser/nvim-origami",
	event = "VeryLazy",
	opts = {
		foldtext = {
			lineCount = {
				template = " %d",
			},
		},
	},
	init = function()
		vim.o.foldcolumn = "1" -- shows a dedicated column for folds

		vim.opt.foldlevel = 99
		vim.opt.foldlevelstart = 99

		local fold_util = require("theprimeagen.fold")

		vim.keymap.set("n", "<CR>", "za", { noremap = true, silent = true })
		vim.keymap.set("n", "[[", fold_util.goto_previous_fold, { noremap = true, silent = true })
		vim.keymap.set("n", "]]", "zj", { noremap = true, silent = true })

		vim.api.nvim_create_autocmd({ "TextChanged", "InsertLeave", "LspAttach" }, {
			callback = function(opts)
				fold_util.update_ranges(opts.buf)
			end,
		})

		local last_row = nil
		vim.api.nvim_create_autocmd("CursorMoved", {
			callback = function(opts)
				local row = vim.api.nvim_win_get_cursor(0)[1]
				if row ~= last_row then
					last_row = row

					fold_util.update_current_fold(row, opts.buf)
				end
			end,
		})

		vim.api.nvim_create_autocmd({ "BufUnload", "BufWipeout" }, {
			callback = function(opts)
				fold_util.clear(opts.buf)
			end,
		})
		vim.api.nvim_create_autocmd("FileType", {
			pattern = "python",
			callback = function(opts)
				vim.api.nvim_buf_set_option(opts.buf, "foldmethod", "expr")
				vim.api.nvim_buf_set_option(opts.buf, "foldexpr", "nvim_treesitter#foldexpr()")
				vim.api.nvim_buf_set_option(opts.buf, "foldlevel", 99)
				vim.api.nvim_buf_set_option(opts.buf, "foldlevelstart", 99)
			end,
		})
		vim.opt.statuscolumn = "%!v:lua.StatusCol()"
		function _G.StatusCol()
			return fold_util.statuscol()
		end
	end,
}
