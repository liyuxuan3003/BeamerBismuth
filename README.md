# BeamerBismuth

BeamerBismuth提供了一个适用于幻灯片制作的文档类`beamer-bismuth`，以Git子模块方式引入，基于`ctexbeamer`和`beamer`。

BeamerBismuth的命名遵守"功能+同首字母元素名"的规则，Bismuth为第83号元素铋（Bi）。

BeamerBismuth是LumosLaTeX计划的一部分：https://github.com/liyuxuan3003/LumosLaTeX

若需要完整的模板工程，参见BeamerBismuthTemplate：https://github.com/liyuxuan3003/BeamerBismuthTemplate

推荐搭配Minimus使用：https://github.com/liyuxuan3003/Minimus

## 主要特点

- 灵活地在`ctexbeamer`和`beamer`间进行中英文切换。
- 使用Noto Serif、Noto Sans、FandolFang的开源中文字体。
- 16:9宽屏比例，使用Luebeck、seahorse、miniframes主题组合。
- 标题和数学使用衬线字体，正文使用等线字体。
- 标题前自动插入标题页。
- 添加段间距，脚注不缩进。
- 图片和表格进行编号。
- 默认加载`hyperref`引入超链接。

## 文档选项

| 选项 | 默认值 | 说明 |
|------|--------|------|
| `language=` | `zh-cn` | 语言，可选`zh-cn`或`en-us` |
| `indent=` | `false` | 缩进，可选`true`或`false` |

## 引入方式

BeamerBismuth以Git子模块的形式引入项目

```bash
git submodule add git@github.com:liyuxuan3003/BeamerBismuth.git beamer-bismuth
```

在主文件顶层指定输入路径

```latex
\makeatletter\def\input@path{{beamer-bismuth}}\makeatother
```

使用文档类

```latex
\documentclass{beamer-bismuth}
```
