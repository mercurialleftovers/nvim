-- cd into the config dir
function godir() vim.cmd("tcd " .. vim.fn.stdpath("config")) end

-- print active lsp clients for the current buffer
function view_lsp_clients()
	local clients = vim.lsp.get_active_clients({ bufnr = 0 })
	if #clients == 0 then
		vim.notify("there are no LSPs running for this buffer.")
	end
	for _, client in pairs(clients) do
		vim.print(client.name)
	end
end

vim.api.nvim_create_user_command("Godir", godir, { nargs = 0, range = false, bang = false })
vim.api.nvim_create_user_command("ViewLsps", view_lsp_clients, { nargs = 0, range = false, bang = false })


-- TODO(bader): debug this shit
-- sourcing lua files instead of running them externally in a cmdline env like python or js
vim.api.nvim_create_autocmd("FileType",
	{
		pattern = "lua",
		callback = function()
			vim.notify("a lua file was opened")
			vim.keymap.set("v", "<F5>", ":'<,'>source<Enter>")
			vim.keymap.set("n", "<F5>", ":%source<Enter>")
		end,
	}
)
