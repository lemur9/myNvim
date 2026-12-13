# LemurVim · LazyVim 分支

在本机运行 `nvim`，按空格稍等即可查看按键提示。常用操作见 [快捷键](keymaps.md)。
原版配置保留在 `lemur` 分支。两个分支共用插件目录，切换前先关闭 Neovim，避免执行 `:Lazy clean` 删除另一分支需要的插件。

## 修改配置

- `lua/config/options.lua` 管理编辑习惯，`keymaps.lua` 管理自定义快捷键。
- `lua/config/autocmds.lua` 管理 Markdown 待办和日期高亮。
- `lua/plugins/` 存放个人插件和对默认插件的调整。
- `lua/snippets/` 存放 Lua、Java、Markdown 和通用代码片段。
- `:LazyExtras` 管理扩展，选择保存在 `lazyvim.json`。Vue 扩展包含 TypeScript，Java 扩展使用 JDTLS 和 Mason 的 Lombok。
- `:Mason` 查看语言服务安装情况，`:LspInfo` 检查当前文件。Java 项目请从项目根目录打开，并准备好 JDK。
- `:Codeium Auth` 仅在需要重新登录时使用。AI 补全依赖外部服务，处理敏感项目时可通过 `:LazyExtras` 关闭 Codeium 并重启。
- Markdown 预览沿用本机 Edge Beta 和自定义 CSS，打开 Markdown 会自动预览。
