" =========================== PLUG ===========================
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif
" =========================== PLUG ===========================

" =========================== REMAP ===========================
let g:mapleader = " "
" =========================== REMAP ===========================

" =========================== SETTINGS ===========================
set number

set tabstop=4
set softtabstop=4
set shiftwidth=4
set expandtab

set smartindent
set nowrap

set nohlsearch
set incsearch

set termguicolors

set scrolloff=8
set signcolumn=yes

set updatetime=50

set mouse=

colorscheme zaibatsu
" =========================== SETTINGS ===========================

" =========================== PLUGINS ===========================
call plug#begin()

Plug 'tpope/vim-commentary'

call plug#end()
" =========================== PLUGINS ===========================

