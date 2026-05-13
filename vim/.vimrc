" Docs: https://vimhelp.org/
" Options reference: https://vimhelp.org/options.txt.html
" Key mapping: https://vimhelp.org/map.txt.html

" 从当前文件位置推断仓库路径，确保未设置环境变量时也能正常加载
if empty($OH_MY_CONFIG)
  let $OH_MY_CONFIG = fnamemodify(resolve(expand('<sfile>:p')), ':h:h')
endif
if &verbose > 0 | echom "[debug] OH_MY_CONFIG=" . $OH_MY_CONFIG | endif
let @" = "[debug] OH_MY_CONFIG=" . $OH_MY_CONFIG

" ── Compatibility ─────────────────────────────────────────────────────────────
set nocompatible
set helplang=cn
set shortmess=atI

" ── Encoding ──────────────────────────────────────────────────────────────────
set encoding=utf-8
set fileencoding=utf-8
set fileencodings=utf-8,gbk,gb2312,ucs-bom,gb18030

" ── File ──────────────────────────────────────────────────────────────────────
filetype plugin indent on
set autoread
set nobackup
set noswapfile
set confirm
set history=1000

" ── Mouse ─────────────────────────────────────────────────────────────────────
set mouse=a
set selection=inclusive

" ── UI ────────────────────────────────────────────────────────────────────────
set t_Co=256
set number
set relativenumber
set ruler
set rulerformat=%15(%c%V\ %p%%%)
set cursorline
set title
set scrolloff=5
set novisualbell
set cmdheight=2
set showcmd
set laststatus=2
set statusline=%F%y%r%m%*%=[%l/%L:%c][%p%%]

syntax on

" ── Indent ────────────────────────────────────────────────────────────────────
set autoindent
set smartindent
set expandtab
set shiftwidth=2
set tabstop=2
set softtabstop=2
set backspace=indent,eol,start

" ── Fold ──────────────────────────────────────────────────────────────────────
set foldenable
set foldmethod=syntax
set foldlevel=100

" ── Wrap ──────────────────────────────────────────────────────────────────────
set wrap
set linebreak

" ── Search ────────────────────────────────────────────────────────────────────
set incsearch
set hlsearch
set ignorecase
set smartcase

" ── Match ─────────────────────────────────────────────────────────────────────
set showmatch
set matchtime=10

" ── Platform-specific ────────────────────────────────────────────────────────
" 在 IdeaVim 中平台文件已由 .ideavimrc 直接 source，跳过避免重复加载
if !has('ide')
  let s:os = substitute(system('uname -s'), '\n', '', '')
  if s:os ==# 'Darwin'
    source $OH_MY_CONFIG/vim/platform/macos.vim
    if &verbose > 0 | echom "[debug] loaded platform/macos.vim" | endif
  elseif filereadable('/proc/version') && system('grep -qi microsoft /proc/version; echo $?') ==# "0\n"
    source $OH_MY_CONFIG/vim/platform/wsl2.vim
    if &verbose > 0 | echom "[debug] loaded platform/wsl2.vim" | endif
  else
    source $OH_MY_CONFIG/vim/platform/linux.vim
    if &verbose > 0 | echom "[debug] loaded platform/linux.vim" | endif
  endif
endif

source $OH_MY_CONFIG/vim/keymaps.vim
source $OH_MY_CONFIG/vim/ide-keymaps.vim

