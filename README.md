<p align="center">
  <h1 align="center">CNKI Codex Skills</h1>
  <p align="center">面向 Codex 的中国知网检索、期刊核验、引用导出与 Zotero 工作流技能集</p>
</p>

<p align="center">
  <a href="./许可证.md"><img alt="License: MIT" src="https://img.shields.io/badge/License-MIT-2ea44f"></a>
  <img alt="Codex Skill" src="https://img.shields.io/badge/Codex-Skills-111827">
  <img alt="CNKI" src="https://img.shields.io/badge/CNKI-Research-2563eb">
  <img alt="Zotero" src="https://img.shields.io/badge/Zotero-Supported-cc2936">
</p>

<p align="center">
  <a href="#快速安装">快速安装</a>
  ·
  <a href="#技能清单">技能清单</a>
  ·
  <a href="#使用示例">使用示例</a>
  ·
  <a href="#联系与交流">联系与交流</a>
</p>

---

## 项目简介

这是基于 [cookjohn/cnki-skills](https://github.com/cookjohn/cnki-skills) 二次适配的 Codex skills，用于在 Codex 中辅助操作 [中国知网 CNKI](https://www.cnki.net)：论文检索、高级检索、结果解析、论文详情提取、期刊检索、期刊收录查询、期刊目录浏览、授权下载触发，以及 Zotero 引用导出。

原项目面向 Claude Code/Chrome DevTools MCP 的 slash-command 写法；本仓库已改造为 Codex 可发现、可全局安装、可组合调用的 `SKILL.md` 结构。

## 核心能力

| 能力 | 说明 |
| --- | --- |
| 文献检索 | 按关键词或高级条件检索 CNKI 论文，并提取结构化结果 |
| 结果处理 | 解析结果页、翻页、排序，保留详情 URL 和导出 ID |
| 论文详情 | 提取题名、作者、机构、摘要、关键词、基金、分类号 |
| 期刊核验 | 查询北大核心、CSSCI、CSCD、SCI、EI、AMI、影响因子等 |
| 期刊目录 | 浏览指定期刊的年份、期号与论文目录 |
| 引用导出 | 输出 GB/T 7714 引文，批量导入 Zotero |
| 授权下载 | 在用户已登录且有权限时触发 PDF/CAJ 下载 |

## 快速安装

Windows PowerShell：

```powershell
.\scripts\安装到Codex全局技能.ps1
```

如需覆盖已存在的同名技能：

```powershell
.\scripts\安装到Codex全局技能.ps1 -Force
```

安装目标默认为：

```text
%USERPROFILE%\.codex\skills
```

安装后重启或刷新 Codex 会话，让新的 skills 进入可发现列表。

## 前置要求

- Codex Desktop 或支持 Codex skills 的 Codex 环境。
- 可用的浏览器自动化能力，推荐 Codex Browser/in-app browser。
- 访问 CNKI 所需的网络、账号、机构权限由用户自行准备。
- Zotero 导出需要 Zotero 桌面端运行，并开启本地 Connector API：`http://127.0.0.1:23119/connector`。
- Python 3，仅在使用 `cnki-export/scripts/push_to_zotero.py` 写入 Zotero 时需要。

## 技能清单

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

## 仓库结构

```text
skills/
  cnki-researcher/
  cnki-search/
  cnki-advanced-search/
  cnki-parse-results/
  cnki-navigate-pages/
  cnki-paper-detail/
  cnki-journal-search/
  cnki-journal-index/
  cnki-journal-toc/
  cnki-download/
  cnki-export/
scripts/
  安装到Codex全局技能.ps1
素材/
  微信群聊二维码.png
```

## 联系与交流

邮箱：<vluckyzhang@163.com>

<p align="center">
  <img src="./素材/微信群聊二维码.png" alt="微信群聊二维码：2026 All in AI 交流学习" width="320">
</p>

<p align="center">微信群：2026 All in AI 交流学习。若二维码过期，可通过邮箱联系更新。</p>

## 合规与限制

- 本项目不包含 CNKI 论文全文，也不提供绕过登录、验证码、机构授权、付费墙或下载限制的方法。
- 下载 skill 只点击页面中用户已有权限可见的下载入口；实际下载位置由浏览器设置决定。
- CNKI 页面结构可能变化；skill 中保留了已验证的 DOM 选择器，失效时需要重新核验并更新。
- 对“核心期刊”“CSSCI/CSCD 收录”等结论，优先展示页面证据；涉及具体年份版本时应进一步核验官方目录。

## 上游与授权

- 上游项目：[cookjohn/cnki-skills](https://github.com/cookjohn/cnki-skills)
- 上游 README 声明 License 为 MIT；本仓库保留该授权声明，并在 [许可证.md](./许可证.md) 中补充 MIT 许可文本和改编说明。
- 本次适配保留原项目的核心思路、DOM 选择器和 Zotero 推送脚本，并重写为 Codex skill 安装与使用方式。
