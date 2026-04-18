" =========================== PLUG ===========================
let data_dir = has('nvim') ? stdpath('data') . '/site' : '~/.vim'
if empty(glob(data_dir . '/autoload/plug.vim'))
  silent execute '!curl -fLo '.data_dir.'/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif
" =========================== PLUG ===========================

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

set noshowmode

colorscheme zaibatsu
" =========================== SETTINGS ===========================

" =========================== STATUSLINE ===========================
" Inspiration : https://nuxsh.is-a.dev/blog/custom-nvim-statusline.html
" Inspiration : https://shapeshed.com/vim-statuslines/
function! StatuslineMode() 
    let mode = mode()
    if mode == "n"
        return " NORMAL  "
    endif
    if mode == "i"
        return " INSERT  "
    endif
    if mode == "v"
        return " VISUAL  "
    endif
    if mode == "V"
        return "VIS LINE "
    endif
    if mode == "c"
        return "COMMAND  "
    endif
    return "   " . mode . "   "
endfunction

set laststatus=2
set statusline=%#ModeMsg#\ 
set statusline+=%{StatuslineMode()}
set statusline+=%#StatuslineNC#\ 
set statusline+=%f\ %m\ %r\ 
set statusline+=%y\ 
set statusline+=%=
set statusline+=%#Statusline#
set statusline+=\ %l:%c\ 
set statusline+=%#Normal#
" =========================== STATUSLINE ===========================

" =========================== PLUGINS ===========================
call plug#begin()

Plug 'tpope/vim-commentary'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'junegunn/fzf.vim'
Plug 'tpope/vim-vinegar'
Plug 'prabirshrestha/vim-lsp'

call plug#end()
" =========================== PLUGINS ===========================

" =========================== REMAP ===========================
let g:mapleader = " "

" commentary remaps
nnoremap <leader>c :Commentary<CR>
vnoremap <leader>c :Commentary<CR>

" fzf remaps
nnoremap <leader>ff :Files<CR>
nnoremap <leader>fg :GFiles<CR>
nnoremap <leader>fs :exec ":BLines " . input("> String to look for: ")<CR>
nnoremap <leader>fb :Buffers<CR>

if executable("rg")
    command! -bang -nargs=* LucRG call fzf#vim#grep2("rg --column --line-number --no-heading --color=always --smart-case --hidden -- ", <q-args>, fzf#vim#with_preview(), <bang>0)',
    command! -bang -nargs=* LucAskRG call fzf#vim#grep("rg --column --line-number --no-heading --color=always --smart-case --hidden '" . input("> Regex pattern to look for: ") . "' -g '" . fzf#shellescape(<q-args>) . "'", fzf#vim#with_preview(), <bang>0)
    nnoremap <leader>fr :LucRG<CR>
    nnoremap <leader>fd :LucAskRG<CR>
else
    echo "Install ripgrep from https://github.com/BurntSushi/ripgrep#installation"
endif

function! s:on_lsp_buffer_enabled() abort
    setlocal omnifunc=lsp#complete
    setlocal signcolumn=yes
    if exists('+tagfunc') | setlocal tagfunc=lsp#tagfunc | endif
    nmap <buffer> gd <plug>(lsp-definition)
    nmap <buffer> gs <plug>(lsp-document-symbol-search)
    nmap <buffer> gS <plug>(lsp-workspace-symbol-search)
    nmap <buffer> gr <plug>(lsp-references)
    nmap <buffer> gi <plug>(lsp-implementation)
    nmap <buffer> gt <plug>(lsp-type-definition)
    nmap <buffer> <leader>rn <plug>(lsp-rename)
    nmap <buffer> [g <plug>(lsp-previous-diagnostic)
    nmap <buffer> ]g <plug>(lsp-next-diagnostic)
    nmap <buffer> K <plug>(lsp-hover)
    nnoremap <buffer> <expr><c-f> lsp#scroll(+4)
    nnoremap <buffer> <expr><c-d> lsp#scroll(-4)

    " Auto format on write
    let g:lsp_format_sync_timeout = 1000
    autocmd! BufWritePre * call execute('LspDocumentFormatSync')
endfunction
" =========================== REMAP ===========================

" =========================== PLUGIN OPTIONS ===========================
" lsp setup
augroup lsp_install
    au!
    autocmd User lsp_buffer_enabled call s:on_lsp_buffer_enabled()
augroup END
" =========================== PLUGIN OPTIONS ===========================
