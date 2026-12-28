> neovim configuration of lua only

### Previews

![neovim-preview](https://i.imgur.com/fY6sbBh.png)

### Required

- lua
- python (pynvim)

check your depend by `:checkhealth`

### Layout

```
.
├── assets
│   └── obsidian_templates     # obsidian 模板
├── init.lua
├── lua
│   ├── base                   # neovim 基础配置，不依赖插件
│   │   ├── autocmd.lua
│   │   ├── diagnostic.lua
│   │   ├── environment.lua
│   │   ├── init.lua
│   │   ├── keymaps.lua
│   │   ├── launcher.lua
│   │   └── util.lua
│   ├── plugins                # 插件 spec（按领域拆分）
│   │   ├── configs            # 纯 opts 表
│   │   │   ├── cmp.lua
│   │   │   ├── conform.lua
│   │   │   ├── gitsigns.lua
│   │   │   ├── mason.lua
│   │   │   ├── neorg.lua
│   │   │   ├── obsidian.lua
│   │   │   ├── snacks.lua
│   │   │   ├── sniprun.lua
│   │   │   ├── tokyonight.lua
│   │   │   └── treesitter.lua
│   │   ├── setup              # 运行时初始化逻辑
│   │   │   ├── dap.lua
│   │   │   ├── lsp.lua
│   │   │   ├── mason.lua
│   │   │   ├── neorg.lua
│   │   │   └── snacks.lua
│   │   ├── core.lua           # 公共依赖 / mini / oil / notify
│   │   ├── ui.lua             # noice / snacks / bqf / tokyonight / which-key 等
│   │   ├── editor.lua         # gitsigns / todo / spectre / diffview / ufo 等
│   │   ├── languages.lua      # go / rust / godot / dbee / leetcode
│   │   ├── notes.lua          # markdown / obsidian
│   │   ├── completion.lua     # blink.cmp / LuaSnip
│   │   ├── lsp.lua            # lspconfig / mason / conform
│   │   ├── dap.lua            # dap / dap-ui / dap-go
│   │   ├── treesitter.lua     # treesitter / textobjects / context
│   │   ├── extras.lua         # opencode / octo / pantran / 其他小插件
│   │   ├── mini.lua           # mini.nvim 系列 spec
│   │   ├── keymaps.lua        # lazy keys 与全局映射表
│   │   └── init.lua           # lazy.nvim 引导与模块导入
│   └── toolchain.lua          # LSP / Mason / DAP 工具清单的单一来源
├── snippets
│   ├── lua                    # 由 LuaSnip 加载的 Lua snippets
│   ├── *.json                 # VSCode 格式 JSON snippets（由 blink 默认 snippet source 加载）
│   └── README.md
├── .luarc.json
├── stylua.toml
└── README.md
```

### Conventions

- `lua/base/` 只放 Neovim 核心选项、autocmd 和基础键位，不引用具体插件。
- `lua/plugins/*.lua` 按领域返回 lazy.nvim spec。
- `lua/plugins/configs/` 只返回 `opts` 表，不产生加载期副作用。
- `lua/plugins/setup/` 放需要在插件 `config` / `init` 中执行的运行时初始化逻辑。
- 暂时关闭的插件保留在所属领域 spec 文件中，用 `enabled = false` 关闭；不要移到单独文件或删除。
- `lua/toolchain.lua` 统一维护 LSP server、Mason 包和 DAP adapter 清单。

### Feature

- Theme : `tokyonight.nvim`
- File Manager: `mini.files`
- Picker : `snacks-picker`
- Completion : `blink.cmp`
- LSP / Format: `nvim-lspconfig` + `mason.nvim` + `conform.nvim`
- Debug: `nvim-dap` + `nvim-dap-ui`
- Syntax: `nvim-treesitter`
