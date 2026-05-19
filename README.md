# BeamerBismuth

基于`ctexbeamer`（中文）和`beamer`（英文）的幻灯片文档类，16:9比例，预配Luebeck主题、seahorse色彩、miniframes导航、章节间自动标题页和帧编号。

BeamerBismuth的命名遵守"功能+同首字母元素名"的规则，Bismuth为第83号元素铋（Bi）。

若需要完整的模板工程，参见BeamerBismuthTemplate：https://github.com/liyuxuan3003/BeamerBismuthTemplate。

推荐搭配Minimus使用：https://github.com/liyuxuan3003/Minimus。

## 文档选项

| 选项 | 说明 |
|------|------|
| `language=zh-cn` | 语言，可选`zh-cn`或`en-us` |
| `indent=false` | 首行缩进，可选`true`或`false` |

## 引入方式

BeamerBismuth以Git子模块形式引入项目：

```bash
git submodule add git@github.com:liyuxuan3003/BeamerBismuth.git beamer-bismuth
```

在主文件顶层指定输入路径：

```latex
\makeatletter\def\input@path{{beamer-bismuth}}\makeatother
```

使用文档类：

```latex
\documentclass{beamer-bismuth}
```
