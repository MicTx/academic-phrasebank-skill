# Academic Phrasebank Skill

`academic-phrasebank-skill` 是面向 Codex 和 Claude Code、以证据为边界的科研英语编辑 skill。

[English](README.en.md) | [简体中文](README.md)

[![License: PolyForm Noncommercial 1.0.0](https://img.shields.io/badge/license-PolyForm%20Noncommercial%201.0.0-blue.svg)](LICENSE)
[![Release](https://img.shields.io/github/v/release/MicTx/academic-phrasebank-skill)](https://github.com/MicTx/academic-phrasebank-skill/releases/latest)

它可以起草、翻译、重构、诊断和润色科研手稿，同时保留作者的证据、术语、引用和不确定性。

核心原则很简单：**让语言和证据一样清楚，但不要让语言比证据更强。** 内置 Phrasebank 提供修辞模式，不会为手稿提供事实。

> [!WARNING]
> 这个 skill 改善表达和结构，但不会核验研究结果、创建参考文献，也不会让论点强于已有证据。

## 从这里开始

1. 使用 `./install.sh` 安装 skill。
2. 在 Codex 或 Claude Code 会话中调用 `$academic-phrasebank-skill`。
3. 说明任务、手稿章节、需要保护的内容和交付格式。

```text
$academic-phrasebank-skill
Polish this Results paragraph. Preserve every number, citation, variable,
and uncertainty marker. Do not add interpretation or references.
```

如果还不清楚问题在哪一层，可以先请求诊断：

```text
$academic-phrasebank-skill
Diagnose this Discussion section at manuscript, section, paragraph,
sentence, and phrase levels. Do not rewrite it yet. Keep [REF] unchanged.
```

## 它会保护什么

- 数字、单位、变量、统计符号、样本量和方向。
- 术语、缩写、方法名、引用和 `[REF]` 等占位符。
- 观察、关联、可能机制、含义和建议之间的证据差异。
- 样本、研究设计和证据支持的范围。

改稿时会核对每项数据和引文属于哪条主张。只要求改语法时，保留原来的科学判断。明确要求收窄结论或给出事实更正时，再同步检查摘要、正文和图表中受影响的表述。

这个 skill 不会编造结果、机制、方法、参考文献或统计数据，也不会把 Phrasebank 示例中的 `X`、`Smith` 或 `Jones` 变成用户研究的事实。

## 比较两份稿件

可以直接要求“逐条比较原稿和改稿，指出数字、引文归属或语气变化，先不要改写”。已有 UTF-8 纯文本文件时，还可以在技能目录用 Python 3.9 或以上版本离线检查。

```bash
python3 scripts/check_preservation.py original.txt revised.txt
```

普通模式按全文统计数字、常见单位、引文和占位符的出现次数。重排段落后，可用 [`--claims` 逐条核对](academic-phrasebank-skill/docs/tutorial.md#离线核对)，发现总数不变但引文换了位置的情况。标记一致仍需复核否定、方向、范围和证据强度。日常编辑无需安装 Python。

## 选择合适的指南

- [中文介绍](academic-phrasebank-skill/docs/introduction.md) 说明 skill 的用途和边界。
- [教程](academic-phrasebank-skill/docs/tutorial.md) 通过一个受约束的 Results 修改示例说明使用方法。
- [Skill 契约](academic-phrasebank-skill/SKILL.md) 是模型执行任务时遵循的契约。
- [参考索引](academic-phrasebank-skill/references/index.md) 将任务路由到最小的参考文件集合。
- [修订框架](academic-phrasebank-skill/references/revision-framework.md) 定义多层次修订流程。

## 安装

可以从源码仓库或发布归档运行安装器：

```bash
./install.sh
```

请保留安装器旁的 `skill-files.txt` 和技能目录。安装器只复制清单中的文件。再次运行会替换已安装的副本，两个目标都安装成功后才会删除旧名称 `academic-phrasebank-assistant` 和 `sci-academic-writing` 的目录。如有本地修改，请先备份。

默认会同时安装到 Codex 和 Claude Code。可以使用独立目录进行 smoke test：

```bash
test_root=$(mktemp -d)
CODEX_SKILLS_DIR="$test_root/codex" \
CLAUDE_SKILLS_DIR="$test_root/claude" \
./install.sh
```

可安装的 skill 名称是 `academic-phrasebank-skill`。

## 参考来源

参考页来自曼彻斯特大学公开发布的 [Manchester Academic Phrasebank](https://www.phrasebank.manchester.ac.uk/about-academic-phrasebank/)。[来源覆盖说明](academic-phrasebank-skill/references/source-coverage.md)记录抓取页面、排除项、数量和来源 URL。

参考页是修辞模式库，不是科学事实来源。应根据用户的论点改写模式，不能把示例当作证据。重新分发或修改上游材料前，请阅读 [NOTICE.md](NOTICE.md)。

## 帮助与贡献

- [支持](SUPPORT.md) 说明使用问题或 bug 报告应包含哪些信息。
- [安全策略](SECURITY.md) 说明如何私下报告漏洞。
- [变更日志](CHANGELOG.md) 记录公开变更。

## 许可证

本版本的原创软件代码（含安装器）采用 [PolyForm Noncommercial 1.0.0](LICENSE)，商业使用需另获书面授权。原创项目文档采用 [Apache License 2.0](LICENSE-APACHE)。Phrasebank 派生材料仍属于上游材料；归属与来源信息见 [NOTICE.md](NOTICE.md)。
