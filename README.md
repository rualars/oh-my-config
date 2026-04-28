# oh-my-config

让你随处开启自己最舒适的状态

支持平台：macOS / Linux / WSL2

## 快速开始

```bash
git clone <repo> ~/oh-my-config
cd ~/oh-my-config

# 安装工具 + 初始化配置（一步到位）
./init.sh --install

# 让环境变量在当前 shell 立即生效
source ~/.zshrc
```

## 脚本说明

### `install.sh` — 安装工具

```bash
./install.sh              # 安装全部工具
./install.sh nvim zsh     # 只安装指定工具
```

支持的模块：`vim` `nvim` `zsh` `ohmyzsh` `kitty`

### `init.sh` — 初始化配置

```bash
./init.sh                       # 初始化全部模块
./init.sh nvim zsh              # 只初始化指定模块
./init.sh --install             # 先安装全部工具，再初始化
./init.sh --install nvim zsh    # 先安装指定工具，再初始化全部
```

初始化做的事：

- **vim**：`~/.vimrc` 软链接到仓库；生成 `~/.ideavimrc` 包装文件
- **nvim**：克隆 LazyVim starter（如不存在），逐文件软链接 `lua/config/` 和整体软链接 `lua/plugins/`
- **zsh**：生成 `~/.zshrc` 包装文件（含 `OH_MY_CONFIG` 路径），创建空的 `~/.zshrc.local`
- **kitty**：生成 `~/.config/kitty/kitty.conf` 包装文件

## 目录结构

```text
oh-my-config/
├── install.sh              # 安装工具
├── init.sh                 # 初始化配置
├── scripts/
│   └── utils.sh            # 公共函数
├── vim/                    # vim 配置
│   ├── .vimrc              # 主配置
│   ├── keymaps.vim         # 快捷键
│   ├── ide-keymaps.vim     # IdeaVim 专属快捷键
│   └── platform/           # 平台差异配置
├── nvim/                   # neovim 配置（LazyVim）
│   └── lua/
│       ├── config/
│       │   ├── keymaps.lua
│       │   ├── options.lua
│       │   ├── autocmds.lua
│       │   └── platform/   # 平台差异配置（clipboard、JDK 路径等）
│       └── plugins/        # 个人插件配置
│           ├── colorscheme.lua
│           ├── java.lua
│           ├── snacks.lua
│           └── which-key.lua
├── zsh/                    # zsh 配置
│   ├── .zshrc              # 主配置（ohmyzsh 初始化）
│   ├── aliases.zsh         # 命令别名
│   ├── exports.zsh         # 环境变量
│   ├── functions.zsh       # 自定义函数
│   └── platform/           # 平台差异配置
├── kitty/                  # kitty 配置
│   ├── kitty.conf          # 入口，include 各子配置
│   ├── font.conf           # 字体
│   ├── cursor.conf         # 光标
│   ├── scrollback.conf     # 滚动
│   ├── bell.conf           # 铃声
│   ├── window.conf         # 窗口
│   ├── tab.conf            # 标签栏
│   ├── keymaps.conf        # 快捷键
│   └── platform/           # 平台差异配置（macOS 专属选项等）
└── docs/                   # 参考文档
    ├── intellij-actions.txt
    └── kitty/              # kitty 配置文档中文翻译
```

## 本机专属配置

`~/.zshrc.local` 用于存放不进仓库的机器专属配置，如公司 VPN、特定工具路径、API key 等。每台机器手动创建和维护。

## 换电脑

```bash
git clone <repo> ~/oh-my-config
cd ~/oh-my-config
./init.sh --install
source ~/.zshrc
# 手动创建 ~/.zshrc.local，写入本机专属配置
# 按需修改 nvim/lua/config/platform/<os>.lua（如 java_jdk_home）
```

## 注意事项

- nvim 需要 Java 开发时，在对应平台文件 `nvim/lua/config/platform/<os>.lua` 中设置 `vim.g.java_jdk_home`，
jdtls 要求 JDK 21+
- zsh 插件（zsh-syntax-highlighting、zsh-autosuggestions）需要手动安装或通过 ohmyzsh 插件管理
