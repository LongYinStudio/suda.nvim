-- Auto-load suda.nvim commands when added to runtimepath
if vim.g.loaded_suda == 1 then
	return
end
vim.g.loaded_suda = 1

-- When managed by lazy.nvim, defer default setup so lazy.nvim's `opts` / `config`
-- runs first without triggering a premature buffer scan using default options.
if package.loaded["lazy"] then
	vim.schedule(function()
		local suda = require("suda")
		if not suda._setup_called then
			suda.setup()
		end
	end)
else
	require("suda").setup()
end
