" Always show statusline
set laststatus=2

" Absolute numbers in insert mode
" Relative numbers in normal mode
set nu rnu
au InsertEnter * :set norelativenumber
au InsertLeave * :set rnu | :normal! `^

" Add an extra char before wrapping
set virtualedit=onemore

" Wrap when moving or editing
set whichwrap=<,>,[,],h,l
set backspace=indent,eol,start

" Use 4 spaces, not tabs
set tabstop=4 shiftwidth=4
set expandtab smarttab autoindent

" No bells
set belloff=all

" Allow unwritten buffers without backups
set hid
set nobackup nowb

" Highlight searches
set hlsearch incsearch

" Case insensitive searching
set ignorecase smartcase

" Completions
set wildmenu

" Break lines
set linebreak

" Update file with external changes
set autoread

" Syntax highlighting
syntax enable

" Set dir to working dir
" set autochdir
let g:netrw_keepdir= 0 

" Block cursor
let &t_SI = "\e[2 q"
let &t_EI = "\e[2 q"
set guicursor=

command Config :e ~/.vimrc
command MD :set filetype=markdown


" Key remaps
" nnoremap <c-v> "*P
" inoremap <c-v> <esc>"*pi
nnoremap <space>b :BuffergatorOpen <CR>
nnoremap <c-d> :bdelete
nnoremap <space>f :FZF <CR>
nnoremap <s-u> :redo<CR>
nnoremap <c-\> :vsplit<CR>
noremap <c-c> "+y


" Vim Plug
if empty(glob('~/.vim/autoload/plug.vim'))
  silent execute '!curl -fLo ~/.vim/autoload/plug.vim --create-dirs  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'
  autocmd VimEnter * PlugInstall --sync | source $MYVIMRC
endif
call plug#begin('~/.vim/plugged')
Plug 'tpope/vim-vinegar'
Plug 'thedenisnikulin/vim-cyberpunk'
Plug 'pgdouyon/vim-yin-yang'
Plug 'ronwoch/hotline-vim'
Plug 'junegunn/fzf', { 'do': { -> fzf#install() } }
Plug 'vim-airline/vim-airline'
Plug 'vim-airline/vim-airline-themes'
Plug 'jeetsukumaran/vim-buffergator'
Plug 'panozzaj/print_wb'
Plug 'mattn/emmet-vim'
Plug 'mnishz/colorscheme-preview.vim'
" Plug 'wfxr/minimap.vim'
" ^ for the above: nix-shell -p code-minimap
" Plug 'majutsushi/tagbar'
Plug 'ervandew/supertab'
" Plug 'severin-lemaignan/vim-minimap'
call plug#end()

colorscheme hotline
set notermguicolors

" colorscheme cyberpunk
" set termguicolors

" If in tty, use default colorscheme
if $TERM ==# "linux"
    colorscheme default
    set termguicolors
endif

let g:airline_theme='lucius'
let g:minimap_width = 10
"let g:tagbar_ctags_bin='~/Downloads/ctags/ctags.exe'


