# CNKI Codex Skills

这是基于 [cookjohn/cnki-skills](https://github.com/cookjohn/cnki-skills) 二次适配的 Codex skills，用于在 Codex 中辅助操作 [中国知网 CNKI](https://www.cnki.net)：论文检索、高级检索、结果解析、论文详情提取、期刊检索、期刊收录查询、期刊目录浏览、授权下载触发，以及 Zotero 引用导出。

本仓库面向 Codex 的全局 skill 安装结构；原项目面向 Claude Code/Chrome DevTools MCP 的 slash-command 写法已改造为 Codex 可触发的 `SKILL.md` 说明。

## 功能

| Skill | 用途 |
| --- | --- |
| `cnki-researcher` | 编排完整知网调研流程 |
| `cnki-search` | 关键词检索论文 |
| `cnki-advanced-search` | 按作者、题名、期刊、年份、来源类别高级检索 |
| `cnki-parse-results` | 解析当前结果页 |
| `cnki-navigate-pages` | 翻页与排序 |
| `cnki-paper-detail` | 提取论文详情、摘要、关键词、基金、分类号 |
| `cnki-journal-search` | 检索期刊 |
| `cnki-journal-index` | 查询期刊收录、核心/CSSCI/CSCD/EI/SCI 和影响因子 |
| `cnki-journal-toc` | 浏览期刊某年某期目录 |
| `cnki-download` | 在用户有权限时触发 PDF/CAJ 下载 |
| `cnki-export` | 导出引用、生成 GB/T 7714、写入 Zotero |

## 前置要求

- Codex Desktop 或支持 Codex skills 的 Codex 环境。
- 可用的浏览器自动化能力，推荐 Codex Browser/in-app browser。
- 访问 CNKI 所需的网络、账号、机构权限由用户自行准备。
- Zotero 导出需要 Zotero 桌面端运行，并开启本地 Connector API：`http://127.0.0.1:23119/connector`。
- Python 3，仅在使用 `cnki-export/scripts/push_to_zotero.py` 写入 Zotero 时需要。

## 安装到 Codex 全局 skills

Windows PowerShell：

```powershell
.\scripts\安装到Codex全局技能.ps1
```

如果目标 skill 已存在并确认要覆盖：

```powershell
.\scripts\安装到Codex全局技能.ps1 -Force
```

手动安装也可以：

```powershell
$codexHome = if ($env:CODEX_HOME) { $env:CODEX_HOME } else { Join-Path $HOME ".codex" }
New-Item -ItemType Directory -Force (Join-Path $codexHome "skills")
Copy-Item .\skills\* (Join-Path $codexHome "skills") -Recurse -Force
```

安装后重启或刷新 Codex 会话，让新的 skills 进入可发现列表。

## 使用示例

```text
Use $cnki-researcher 检索 2021-2025 年 CSSCI 中关于数字治理的论文，并按被引排序。
```

```text
Use $cnki-journal-index 查询《计算机学报》是否为北大核心、CSCD 或 EI。
```

```text
Use $cnki-export 把当前知网结果页前 5 篇论文导入 Zotero。
```

## 合规与限制

- 本项目不包含 CNKI 论文全文，也不提供绕过登录、验证码、机构授权、付费墙或下载限制的方法。
- 下载 skill 只点击页面中用户已有权限可见的下载入口；实际下载位置由浏览器设置决定。
- CNKI 页面结构可能变化；skill 中保留了已验证的 DOM 选择器，失效时需要重新核验并更新。
- 对“核心期刊”“CSSCI/CSCD 收录”等结论，优先展示页面证据；涉及具体年份版本时应进一步核验官方目录。

## 上游与授权

- 上游项目：[cookjohn/cnki-skills](https://github.com/cookjohn/cnki-skills)
- 上游 README 声明 License 为 MIT；本仓库保留该授权声明，并在 [许可证.md](./许可证.md) 中补充 MIT 许可文本和改编说明。
- 本次适配保留原项目的核心思路、DOM 选择器和 Zotero 推送脚本，并重写为 Codex skill 安装与使用方式。
