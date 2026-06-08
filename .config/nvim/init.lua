-- Noteic līniju numurus un pamata iestatījumus
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.mouse = 'a'
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.termguicolors = true

-- Uzstāda 'lazy.nvim' spraudņu pārvaldnieku
local lazypath = vim.fn.stdpath 'data' .. '/lazy/lazy.nvim'
if not vim.loop.fs_stat(lazypath) then
vim.fn.system {
'git',
'clone',
'--filter=blob:none',
'https://github.com/folke/lazy.nvim.git',
'--branch=stable',
lazypath,
}
end
vim.opt.rtp:prepend(lazypath)

-- Uzstāda skolotāja prasītos spraudņus (Plugins)
require('lazy').setup({
-- 1. LSP Atbalsts (koda pabeigšanai un kļūdām)
{ 'neovim/nvim-lspconfig' },

-- 2. Autocomplete (auto-pabeigšana)
{ 'hrsh7th/nvim-cmp' },
{ 'hrsh7th/cmp-nvim-lsp' },

-- 3. Sintakses iekrāsošana (nvim-treesitter)
{
'nvim-treesitter/nvim-treesitter',
build = ':TSUpdate',
config = function()
require('nvim-treesitter.configs').setup {
ensure_installed = { 'lua', 'vim', 'bash' },
highlight = { enable = true },
}
end,
},

-- 4. Izplūdusī meklēšana (Telescope.nvim)
{
'nvim-telescope/telescope.nvim',
dependencies = { 'nvim-lua/plenary.nvim' },
},

-- 5. Failu pārlūks jeb koks ar ikonām (Neo-tree)
{
'nvim-neo-tree/neo-tree.nvim',
branch = 'v3.x',
dependencies = {
'nvim-lua/plenary.nvim',
'nvim-tree/nvim-web-devicons', -- Nepieciešams ikonām (Nerd Fonts)
'MunifTanjim/nui.nvim',
},
},

-- 6. Statusa josla apakšā (Lualine)
{
'nvim-lualine/lualine.nvim',
dependencies = { 'nvim-tree/nvim-web-devicons' },
config = function()
require('lualine').setup()
end,
},
})
