" Minimal vim config.
" If I want LSP/snippets/completion, I use VS Code or Cursor.
" Vim is for fast text editing in a terminal — keep it that.

set nocompatible
set encoding=utf-8

" Indentation
set expandtab
set tabstop=2
set shiftwidth=2
set autoindent
set smartindent

" Search
set hlsearch
set incsearch
set ignorecase
set smartcase

" Display
set number
set relativenumber
set ruler
set showmatch
syntax on

" Backups: don't litter
set nobackup
set noswapfile
set undofile
set undodir=~/.vim/undo
silent !mkdir -p ~/.vim/undo

" Better split behavior
set splitright
set splitbelow

" jj to escape
inoremap jj <Esc>

" Leader: space
let mapleader = ' '
nnoremap <leader>w :w<CR>
nnoremap <leader>q :q<CR>
nnoremap <leader>h :nohlsearch<CR>
