" Vim keymaps
" Key mapping reference: https://vimhelp.org/map.txt.html

let mapleader = "\<SPACE>"

" ── Insert mode ───────────────────────────────────────────────────────────────
inoremap jk <ESC>

" ── Normal mode ───────────────────────────────────────────────────────────────
nnoremap <CR> o<ESC>
nnoremap H g^
nnoremap L g$
nnoremap * *Nzz

" Window navigation
nnoremap <Leader>wl <C-w>l
nnoremap <Leader>wk <C-w>k
nnoremap <Leader>wj <C-w>j
nnoremap <Leader>wh <C-w>h

" Buffer
nnoremap <leader>bn :bnext<CR>
nnoremap <leader>bp :bprevious<CR>
nnoremap <leader>bd :bdelete<CR>


" ── Visual mode ───────────────────────────────────────────────────────────────
vnoremap H g^
vnoremap L g$
vnoremap <C-c> "+y

" ── Motion ────────────────────────────────────────────────────────────────────
map j gj
map k gk

" ── Command mode ──────────────────────────────────────────────────────────────
cnoremap <C-v> <C-r>+

