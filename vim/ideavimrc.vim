" IdeaVim 专属配置
" IdeaVim 插件文档: https://github.com/JetBrains/ideavim/wiki/IdeaVim-Plugins
" set 命令文档: https://github.com/JetBrains/ideavim/wiki/set-commands

" ── 插件 ──────────────────────────────────────────────────────────────────────
set easymotion
Plug 'machakann/vim-highlightedyank'
Plug 'tpope/vim-commentary'
Plug 'tpope/vim-surround'
Plug 'vim-argtextobj'
Plug 'which-key'

" ── IDE 专属 set ──────────────────────────────────────────────────────────────
set ideajoin                    " 用 IDE 智能 join（J 键更聪明）
set ideamarks                   " vim marks 映射到 IDE 书签
set idearefactormode=keep       " 重构时保持 normal 模式
set scrolloff=5
set incsearch

" ── 按键冲突处理 ──────────────────────────────────────────────────────────────
" 让 IDE 处理这些键，避免与 vim 冲突
sethandler <C-c> a:ide
sethandler <C-v> a:ide
