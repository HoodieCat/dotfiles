local aucmd = vim.api.nvim_create_autocmd

--highlight yanked
aucmd('TextYankPost',{
	group = vim.api.nvim_create_augroup('highlightYanked', { clear = true}),
	callback = function()
		vim.hl.on_yank({ timeout= 300 } )
	end
})

aucmd('BufReadPost',{
	desc = 'Set cursor to wherer it left last time',
	pattern = '*',
	callback = function()
		local last_leave = vim.api.nvim_buf_get_mark(0, '"')
		if last_leave[1] ~= 0 and last_leave[1] <=vim.api.nvim_buf_line_count(0) then
			vim.api.nvim_win_set_cursor(0 , {last_leave[1], last_leave[2]})
			-- vim.cmd('normal!' .. position ..'G')
		end
	end
})

aucmd('BufWritePre', {
	pattern ='*',
	callback =function(args)
		if pcall(require,'conform') then
			require('conform').format( { bufnr = args.buf})
	end
end
})

aucmd('FileType', {
	desc = "no line number when markdown edited",
	pattern = "markdown",
	callback = function(args)
		if vim.o.relativenumber then
			vim.o.relativenumber = false
		end
		if vim.o.number then
			vim.o.number = false
		end
	end
})

aucmd('FileType',{
	pattern = "help",
	callback = function(args)
		vim.b[args.buf].miniindentscope_disable = true
	end
})
 
vim.api.nvim_create_autocmd("FileType",
{
	pattern = { "markdown"},
	callback = function(args)
		print('md loaded')
		require("render-markdown").setup{}
		vim.keymap.set("n","<leader>mt", require("render-markdown").toggle, { buffer = args.buf, desc = "markdown preview toggle"})
	end
})
