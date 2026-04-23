" IDE keymaps (IdeaVim / VSCode Vim / etc.)
" Only loaded when running inside an IDE that sets has('ide')
" IdeaVim docs: https://github.com/JetBrains/ideavim/wiki/Emulated-plugins
" IdeaVim actions: https://github.com/JetBrains/ideavim/wiki/ideaVim-actions

if !has('ide')
  finish
endif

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
nnoremap <Leader>c  :action GotoClass<CR>
nnoremap <Leader>f  :action FindInPath<CR>
nnoremap <Leader>r  :action ReplaceInPath<CR>
nnoremap <F2>       :action RenameElement<CR>
nnoremap <Leader>=  :action ReformatCode<CR>
vnoremap <Leader>=  :action ReformatCode<CR>

" ── Tabs ──────────────────────────────────────────────────────────────────────
nnoremap <Right>    :action NextTab<CR>
nnoremap <Left>     :action PreviousTab<CR>
nnoremap <Leader>wc :action CloseEditor<CR>
nnoremap <Leader>wo :action CloseAllEditorsButActive<CR>
nnoremap <Leader>wr :action ReopenClosedTab<CR>
nnoremap <Leader>wa :action CloseAllEditors<CR>

" ── Tool windows ──────────────────────────────────────────────────────────────
nnoremap <C-`>     :action ActivateTerminalToolWindow<CR>
nnoremap <Leader>e :action ActivateProjectToolWindow<CR>
