vim9script

# General
g:mapleader = " "
syntax on
filetype plugin indent on
set number
  \ relativenumber
  \ clipboard=unnamedplus
  \ laststatus=2
  \ nowrap
  \ ttimeoutlen=50
  \ updatetime=250
  \ signcolumn=yes
  \ lazyredraw
  \ tags=./tags;,tags;
  \ shell=/bin/sh

# Search
set hlsearch incsearch ignorecase smartcase
nnoremap <ESC><ESC> <cmd>noh<CR>

# Undo
if !isdirectory(expand('~/.vim/undo'))
    mkdir(expand('~/.vim/undo'), 'p')
endif
set undofile undodir=~/.vim/undo

# Plugins
plug#begin()
Plug 'tpope/vim-fugitive'
Plug 'tpope/vim-surround'
Plug 'tpope/vim-repeat'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-vinegar'
Plug 'tpope/vim-sleuth'
Plug 'junegunn/vim-easy-align'
Plug 'powerman/vim-plugin-ruscmd'
Plug 'bfrg/vim-fzy'
plug#end()

packadd! editorconfig

# True Color Support
set termguicolors
set background=light

# Easy-align
xmap ga <Plug>(EasyAlign)
nmap ga <Plug>(EasyAlign)

# Cscope
if has('cscope')
    set csprg=/usr/bin/cscope
    set csto=0
    set cst
    set nocsverb

    var cs_db = filereadable('cscope.out') ? 'cscope.out' : findfile('cscope.out', '.;')
    if !empty(cs_db)
        execute 'cs add ' .. fnameescape(cs_db)
    endif
    set csverb

    nnoremap <leader>cs <cmd>execute 'cs find s ' .. expand('<cword>')<CR>
    nnoremap <leader>cg <cmd>execute 'cs find g ' .. expand('<cword>')<CR>
    nnoremap <leader>cc <cmd>execute 'cs find c ' .. expand('<cword>')<CR>
    nnoremap <leader>cd <cmd>execute 'cs find d ' .. expand('<cword>')<CR>
    nnoremap <leader>ct <cmd>execute 'cs find t ' .. expand('<cword>')<CR>
    nnoremap <leader>cf <cmd>execute 'cs find f ' .. expand('<cfile>')<CR>
endif

# Fzy
g:fzy = {
    findcmd: 'find . -type f -not -path "*/.*"',
    grepcmd: 'grep -rniI --exclude-dir=".*" --color=never',
    grepformat: '%f:%l:%m',
    popupwin: true,
}

nnoremap <leader>f <cmd>FzyFind<CR>
nnoremap <leader>b <cmd>FzyBuffer<CR>
nnoremap <leader>o <cmd>FzyOldfiles<CR>
nnoremap <leader>t <cmd>FzyTjump<CR>
nnoremap <leader>h <cmd>FzyHelp<CR>
nnoremap <leader>g :FzyGrep 
nnoremap <leader>* <cmd>execute 'FzyGrep ' .. expand('<cword>')<CR>
