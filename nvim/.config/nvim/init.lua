require("plugins")

-- Set runtime path
vim.opt.runtimepath:prepend("~/.vim")
vim.opt.runtimepath:append("~/.vim/after")

-- Custom settings
if vim.fn.has('win32') == 1 or vim.fn.has('win64') == 1 then
  vim.g.python3_host_prog = 'C:\\Python38'
end

vim.g.ackprg = 'ag --nogroup --column --ignore .git'
vim.g.airline_powerline_fonts = 1
vim.g['airline#extensions#tabline#enabled'] = 1
vim.g['airline#extensions#tabline#formatter'] = 'unique_tail'
vim.g['airline#extensions#tabline#buffer_nr_show'] = 1
vim.g.one_allow_italics = 1
vim.g.airline_theme = 'catppuccin'

if vim.fn.empty(vim.fn.getenv("TMUX")) == 1 then
  if vim.fn.has("nvim") == 1 then
    vim.fn.setenv("NVIM_TUI_ENABLE_TRUE_COLOR", 1)
  end
  if vim.fn.has("termguicolors") == 1 then
    vim.opt.termguicolors = true
  end
end

vim.cmd [[colorscheme catppuccin-macchiato]]

-- Text rendering options
vim.cmd [[syntax enable]]
vim.opt.softtabstop = 2
vim.opt.encoding = 'utf-8'
vim.opt.linebreak = true
vim.opt.scrolloff = 1

-- User interface options
vim.opt.number = true
vim.opt.ruler = true
vim.opt.showmode = false
vim.opt.mouse:append('a')
vim.opt.cursorline = true
vim.opt.background = 'dark'
vim.opt.splitright = true
vim.opt.title = true

-- Misc options
vim.opt.showmatch = true
vim.opt.clipboard = 'unnamedplus'
vim.opt.autoread = true
vim.opt.swapfile = false
vim.opt.compatible = false
vim.opt.list = true
vim.opt.path:append('**')

-- Performance options
vim.opt.lazyredraw = true
vim.opt.updatetime = 300

-- Search options
vim.opt.hlsearch = true
vim.opt.smartcase = true
vim.opt.ignorecase = true
vim.opt.incsearch = true

-- Indentation options
vim.opt.autoindent = true
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.smarttab = true
vim.opt.expandtab = true
vim.cmd [[filetype indent on]]
vim.opt.shiftround = true

vim.opt.undodir = vim.fn.expand('~/.vim/undodir')
vim.opt.undofile = true

vim.cmd [[hi MatchTag ctermfg=black ctermbg=lightyellow guifg=black guibg=lightyellow]]

-- Autocommands
vim.api.nvim_create_augroup('commands', { clear = true })
vim.api.nvim_create_autocmd('BufEnter', {
  group = 'commands',
  pattern = '*',
  callback = function()
    vim.cmd [[
      inoremap <expr><TAB>  pumvisible() ? "\<C-n>" : "\<TAB>"
      nnoremap <expr> <C-p> (len(system('git rev-parse')) ? ':Files' : ':GFiles --exclude-standard --others --cached')."\<cr>"
      nnoremap <Leader>r :Rg<CR>
      nnoremap <Leader>h :History<CR>
      nnoremap <Leader>a :Ack!<Space>
      nnoremap <Leader>w :Ack!<C-R><C-W><cr>
      nnoremap <silent> <C-A-,> :BufferPrevious<CR>
      nnoremap <silent> <C-A-.> :BufferNext<CR>
      nnoremap <silent> <C-A-<> :BufferMovePrevious<CR>
      nnoremap <silent> <C-A->> :BufferMoveNext<CR>
      nnoremap <silent> <C-A-1> :BufferGoto 1<CR>
      nnoremap <silent> <C-A-2> :BufferGoto 2<CR>
      nnoremap <silent> <C-A-3> :BufferGoto 3<CR>
      nnoremap <silent> <C-A-4> :BufferGoto 4<CR>
      nnoremap <silent> <C-A-5> :BufferGoto 5<CR>
      nnoremap <silent> <C-A-6> :BufferGoto 6<CR>
      nnoremap <silent> <C-A-7> :BufferGoto 7<CR>
      nnoremap <silent> <C-A-8> :BufferGoto 8<CR>
      nnoremap <silent> <C-A-9> :BufferLast<CR>
      nnoremap <silent> <C-A-p> :BufferPin<CR>
      nnoremap <silent> <A-c> :BufferClose<CR>
      nnoremap <silent> <leader>gg :LazyGit<CR>
      noremap <Up> <Nop>
      noremap <Down> <Nop>
      noremap <Left> <Nop>
      noremap <Right> <Nop>
      inoremap <Up> <Nop>
      inoremap <Down> <Nop>
      inoremap <Left> <Nop>
      inoremap <Right> <Nop>
    ]]
  end
})

if vim.fn.exists('&signcolumn') == 1 then
  vim.opt.signcolumn = 'yes'
else
  vim.g.gitgutter_sign_column_always = 1
end
