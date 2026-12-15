# 常用快捷键

按 Esc 回到普通模式，插入模式下也可以快速连按 `jk`。空格开头的按键依次按下。部分终端会拦截 Alt 或功能键组合，可以用右列替代。

| 操作 | 快捷键 | 备用操作 |
| --- | --- | --- |
| 查找文件 | 空格 空格 | 空格 f f |
| 全局搜索 | 空格 / | 空格 s g |
| 文件树 | 空格 e | |
| 切换文件 | Alt + 左右方向键 | Shift + H / L |
| 跳转定义 | Ctrl+B | gd |
| 返回 / 前进 | Ctrl+O / Ctrl+I | |
| 引用 | Alt+F7 | gr |
| 重命名 | Shift+F6 | 空格 c r 或 空格 r n |
| 快速修复 | Alt+Enter | 空格 c a |
| 格式化 | 空格 c f | |
| 保存 | Ctrl+S | :w |
| 撤销 | Ctrl+Z | u |
| 左右分屏 / 上下分屏 | 空格 竖线 / 空格 - | Ctrl+W v / Ctrl+W s |
| 切换并记住主题 | 空格 u C | :LemurColorscheme |
| 翻译 / 朗读 / 输入翻译 | mm / mk / mi | |
| Markdown 预览 | 空格 m k | |
| 切换待办 / 切换并保存 | 回车 / 双击 | |
| Live Server | 空格 l t | |
| 查找键位 | 空格 s k | :map |

补全菜单出现时，Tab 或 Enter 接受选中项。没有菜单时 Tab 可跳到下一处片段占位符。
代码跳转和重命名需要当前文件连接语言服务。Ctrl+B 取代 Vim 默认向上翻页，可用 PageUp。

## IDEA 混合模式

集中配置在 `lua/config/idea.lua`。除最后一行外，下表适用于普通模式和插入模式。

| 快捷键 | 操作 |
| --- | --- |
| Ctrl+Shift+N / Ctrl+N | 查找文件 / 查找类（含接口、枚举和结构体） |
| Ctrl+Shift+F / Ctrl+Shift+R | 项目搜索 / 项目替换 |
| Ctrl+E / Alt+1 | 最近文件 / 项目文件树 |
| Ctrl+Tab / Ctrl+F4 / Alt+F12 | 切换文件 / 关闭文件 / 切换终端 |
| Ctrl+S / Ctrl+Z / Ctrl+Shift+Z | 保存 / 撤销 / 重做 |
| Ctrl+/ / Ctrl+Alt+L | 切换注释 / 格式化文件 |
| Alt+Shift+↑ / ↓ | 上移 / 下移当前行或选区 |
| Ctrl+B / Ctrl+Alt+B | 定义 / 实现 |
| Ctrl+Alt+← / → | 返回 / 前进 |
| Alt+F7 / Shift+F6 / Alt+Enter | 查找引用 / 重命名 / 快速修复 |
| Ctrl+P / Ctrl+Q / Ctrl+Space | 参数提示 / 文档 / 补全 |
| Ctrl+F12 / F2 | 文件结构 / 下一个错误 |
| 仅插入模式 Ctrl+D / Ctrl+Y / Ctrl+F / Ctrl+R | 复制行 / 删除行 / 搜索 / 替换 |

文件内替换会打开 `:%s///gc`，填入查找表达式，右移越过分隔符后输入替换内容，回车逐项确认。
普通模式的 Ctrl+D、Ctrl+Y、Ctrl+F 和 Ctrl+R 仍用于滚动、翻页或重做。
补全菜单打开时，Ctrl+N 选下一项，Ctrl+P 选上一项，也可用上下方向键。Tab 或回车接受。菜单关闭时，Ctrl+N 查找类，Ctrl+P 显示参数提示。Ctrl+/ 原来的终端操作改用 Alt+F12。
