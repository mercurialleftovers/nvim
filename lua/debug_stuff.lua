-- cd into the config dir
function godir() vim.cmd("tcd " .. vim.fn.stdpath("config")) end

-- print active lsp clients for the current buffer
function view_lsp_clients(buf)
	local clients = nil
	if buf then
		clients = vim.lsp.get_clients({ bufnr = buf })
	else
		clients = vim.lsp.get_clients()
	end
	if #clients == 0 then
		vim.notify("there are no LSPs running.")
	end
	for _, client in pairs(clients) do
		vim.print(client.name)
	end
end

vim.api.nvim_create_user_command("Godir", godir, { nargs = 0, range = false, bang = false })
vim.api.nvim_create_user_command("ViewLsps", function() view_lsp_clients(0) end,
	{ nargs = 0, range = false, bang = false })
vim.api.nvim_create_user_command("ViewAllLsps", function() view_lsp_clients(nil) end,
	{ nargs = 0, range = false, bang = false })


-- TODO(bader): debug this shit
-- sourcing lua files instead of running them externally in a cmdline env like python or js
vim.api.nvim_create_autocmd("FileType",
	{
		pattern = "lua",
		callback = function()
			vim.notify("a lua file was opened")
			vim.keymap.set("v", "<S-Enter>", ":'<,'>source<Enter>", { noremap = true, silent = true })
			vim.keymap.set("n", "<F5>", ":%source<Enter>", { noremap = true, silent = true })
		end,
	}
)


-- if 0 then vim.print("0 is soo trueish") end
-- local t = {}
-- t[1] = 20
-- t[12] = 40
-- for idx, val in ipairs(t) do
-- 	vim.print(idx)
-- 	vim.print(val)
-- end
