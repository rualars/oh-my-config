" WSL2: use win32yank if available, otherwise fall back to xclip
if executable('win32yank.exe')
  augroup WSLYank
    autocmd!
    autocmd TextYankPost * call system('win32yank.exe -i --crlf', @")
  augroup END
  nnoremap p :let @"=substitute(system('win32yank.exe -o --lf'), '\n$', '', '')<CR>p
else
  set clipboard=unnamedplus
endif
