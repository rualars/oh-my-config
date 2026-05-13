" IDE keymaps (IdeaVim / VSCode Vim / etc.)
" Only loaded when running inside an IDE that sets has('ide')
" IdeaVim docs: https://github.com/JetBrains/ideavim/wiki/Emulated-plugins
" IdeaVim actions: https://github.com/JetBrains/ideavim/wiki/ideaVim-actions

if !has('ide')
  finish
endif

if &verbose > 0 | echom "[debug] loaded ide-keymaps.vim" | endif

" ── Navigation ────────────────────────────────────────────────────────────────
nnoremap <C-o> :action Back<CR>
nnoremap <C-i> :action Forward<CR>
nnoremap <C-n> :action GotoNextError<CR>
nnoremap <C-p> :action GotoPreviousError<CR>

" ── Debug ─────────────────────────────────────────────────────────────────────
nnoremap <F10> :action ToggleLineBreakpoint<CR>

" ── Code ──────────────────────────────────────────────────────────────────────
nnoremap <Leader>mi :action ImplementMethods<CR>
nnoremap <Leader>mo :action OverrideMethods<CR>
nnoremap <Leader>i  :action GotoImplementation<CR>
nnoremap <Leader>ff  :action GotoClass<CR>
nnoremap <Leader>sg  :action FindInPath<CR>
nnoremap <Leader>sr  :action ReplaceInPath<CR>
nnoremap <F2>       :action RenameElement<CR>
nnoremap <Leader>=  :action ReformatCode<CR>
vnoremap <Leader>=  :action ReformatCode<CR>

" ── Tabs ──────────────────────────────────────────────────────────────────────
nnoremap ]b    :action NextTab<CR>
nnoremap [b     :action PreviousTab<CR>
nnoremap <Leader>bd :action CloseEditor<CR>
nnoremap <Leader>bo :action CloseAllEditorsButActive<CR>
nnoremap <Leader>bl :action CloseAllToTheRight<CR>
nnoremap <Leader>bh :action CloseAllToTheLeft<CR>

" ── Tool windows ──────────────────────────────────────────────────────────────
nnoremap <C-`>     :action ActivateTerminalToolWindow<CR>
nnoremap <Leader>e :action ActivateProjectToolWindow<CR>

" ── Files ─────────────────────────────────────────────────────────────────────
nnoremap <Leader>fr :action RecentFiles<CR>

" ── EasyMotion ────────────────────────────────────────────────────────────────
" s + 两个字符触发双向搜索跳转，与 flash.nvim 默认行为一致
map s <Plug>(easymotion-s2)
