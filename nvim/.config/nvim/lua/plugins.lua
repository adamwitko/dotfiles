local fn = vim.fn

-- Automatically install packer
local install_path = fn.stdpath("data") .. "/site/pack/packer/start/packer.nvim"
if fn.empty(fn.glob(install_path)) > 0 then
	PACKER_BOOTSTRAP = fn.system({
		"git",
		"clone",
		"--depth",
		"1",
		"https://github.com/wbthomason/packer.nvim",
		install_path,
	})
	print("Installing packer close and reopen Neovim...")
	vim.cmd([[packadd packer.nvim]])
end

-- Autocommand that reloads neovim whenever you save the plugins.lua file
vim.cmd([[
  augroup packer_user_config
    autocmd!
    autocmd BufWritePost plugins.lua source <afile> | PackerSync
  augroup end
]])

-- Use a protected call so we don't error out on first use
local status_ok, packer = pcall(require, "packer")
if not status_ok then
	return
end

-- Have packer use a popup window
packer.init({
	display = {
		open_fn = function()
			return require("packer.util").float({ border = "rounded" })
		end,
	},
})

-- Install your plugins here
return packer.startup(function(use)
	use ("wbthomason/packer.nvim") -- Have packer manage itself	
    use 'HerringtonDarkholme/yats.vim'
    use {'neoclide/coc.nvim', branch = 'release'}
    use 'yuezk/vim-js'
    use 'MaxMEllon/vim-jsx-pretty'
    use 'Shougo/denite.nvim'
    use 'scrooloose/nerdcommenter'
    use 'tpope/vim-fugitive'
    use 'airblade/vim-gitgutter'
    use 'kdheepak/lazygit.nvim'
    use 'bling/vim-airline'
    use 'mileszs/ack.vim'
    use {'junegunn/fzf', run = function() vim.fn'fzf#install' end}
    use 'junegunn/fzf.vim'
    use {'catppuccin/nvim', as = 'catppuccin'}
    use 'godlygeek/tabular'
    use 'gabrielelana/vim-markdown'
    use 'posva/vim-vue'
    use 'mustache/vim-mustache-handlebars'
    use 'Valloric/MatchTagAlways'
    use 'evanleck/vim-svelte'
    use 'tpope/vim-vinegar'
    use 'jparise/vim-graphql'
    use 'editorconfig/editorconfig-vim'
    use 'nvim-lua/plenary.nvim'
    use 'sindrets/diffview.nvim'
    use 'romgrk/barbar.nvim'
    use 'hashivim/vim-terraform'
    use 'kyazdani42/nvim-web-devicons'
    use 'bounceme/poppy.vim'
	
    if PACKER_BOOTSTRAP then
		require("packer").sync()
	end
end)
