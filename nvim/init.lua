-- Numbers
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.signcolumn = "yes"
--vim.opt.winborder = "rounded"

-- Tabwidth
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2

-- keymaps
vim.g.mapleader = " "
vim.keymap.set('n', '<leader>o', ":update<CR> :source<CR>")
vim.keymap.set('n', '<leader>e', ":Oil<CR>")
vim.keymap.set('n', '<leader>q', ":q<CR>")
vim.keymap.set('n', '<leader>w', ":w<CR>")
vim.keymap.set('n', '<leader>f', ":Pick files<CR>")
vim.keymap.set('n', '<leader>fb', ":Pick buffers<CR>")
vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format)
vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action)

vim.pack.add({
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/nvim-mini/mini.pick" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = "https://github.com/vague2k/vague.nvim" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
	{ src = "https://github.com/RedsXDD/neopywal.nvim" }
})

-- setups
require("oil").setup()
require("mini.pick").setup()
require("mason").setup()
require("neopywal").setup()
require 'nvim-treesitter'.setup()
require 'nvim-treesitter'.install { 'rust', 'zig', 'go' }

-- pywal16 colorscheme
vim.cmd.colorscheme("neopywal")

-- treesitter start
vim.api.nvim_create_autocmd('FileType', {
	pattern = { 'go', 'zig', 'rust' },
	callback = function() vim.treesitter.start() end,
})

-- lsp enable
vim.lsp.enable({ 'lua_ls', 'gopls' })

vim.api.nvim_create_autocmd('LspAttach', {
	group = vim.api.nvim_create_augroup('my.lsp', {}),
	callback = function(args)
		local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
		local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
		if client:supports_method('textDocument/definition') then
			vim.keymap.set('n', 'gd', vim.lsp.buf.definition)
		end
		if client:supports_method('textDocument/completion') then
			vim.lsp.completion.enable(true, client.id, args.buf, { autotrigger = true })
		end
	end,
})

vim.cmd [[set completeopt+=menuone,noselect,popup]]
