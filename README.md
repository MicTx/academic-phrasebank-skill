# Academic Phrasebank Skill

`academic-phrasebank-skill` 是面向 Codex 和 Claude Code、以证据为边界的科研英语编辑工具。

[English](README.en.md) | [简体中文](README.md)

[![License: PolyForm Noncommercial 1.0.0](https://img.shields.io/badge/license-PolyForm%20Noncommercial%201.0.0-blue.svg)](LICENSE)
[![Release](https://img.shields.io/github/v/release/MicTx/academic-phrasebank-skill)](https://github.com/MicTx/academic-phrasebank-skill/releases/latest)

用它起草、翻译、重构或润色英文手稿，也可以只诊断问题、比较两版文字。修改时要保留每条主张对应的数字、引文、术语和不确定性。

> [!WARNING]
> Phrasebank 提供表达方式，不提供研究证据。工具不会核验研究结果或补造参考文献。请自行复核事实、引文归属和结论强度。

## 安装

从可信的源码仓库或解压后的发布包运行。需要兼容 `sh` 的环境和常用 Unix 工具；日常编辑无需 Python。请将 `install.sh`、`skill-files.txt` 和 `academic-phrasebank-skill/` 放在同一目录。

**升级前先备份本地修改。** 安装器会替换同名技能，并在两端更新成功后移除旧版目录 `academic-phrasebank-assistant` 和 `sci-academic-writing`。不会合并本地修改。

```bash
./install.sh
```

默认同时安装到 `~/.codex/skills/` 和 `~/.claude/skills/`。设置 `CODEX_HOME` 或 `CLAUDE_HOME` 可改变各自的上级目录；`CODEX_SKILLS_DIR` 和 `CLAUDE_SKILLS_DIR` 直接指定技能根目录，优先级更高。两端指向同一目录时只安装一次。

只想试装？以下命令把两份副本放在新建的临时目录，不会更新常用目录：

```bash
trial=$(mktemp -d) &&
CODEX_SKILLS_DIR="$trial/codex" CLAUDE_SKILLS_DIR="$trial/claude" ./install.sh &&
printf '%s\n' "$trial"
```

若安装中断，请先看错误信息。若提示 `.academic-phrasebank-skill.lock`，确认没有其他安装在运行，保留该目录并按[恢复说明](SUPPORT.md#installation-recovery)处理，不要直接删除。

## 开始使用

打开新会话，在 Codex 中输入 `$academic-phrasebank-skill`，在 Claude Code 中输入 `/academic-phrasebank-skill`。说明章节、允许的改动和输出格式，例如：

```text
Polish this Results paragraph. Preserve every number, citation, variable,
and uncertainty marker. Do not add interpretation or references.
```

还不确定哪里有问题？可以先要求诊断：

```text
Diagnose this Discussion section at manuscript, section, paragraph,
sentence, and phrase levels. Do not rewrite it yet. Keep [REF] unchanged.
```

只改语法时保留作者的科学判断。明确给出事实更正时，再检查摘要、正文和图表中受影响的表述。不要把相关性写成因果关系，也不要把范例中的 `X`、`Smith` 或 `Jones` 当作研究事实。

## 比较两份稿件

可直接要求“逐条对照原稿和改稿，指出数值、引文归属和语气变化，先不要改写”。已有 UTF-8 文件时，也可在技能目录用 Python 3.9 或更高版本离线核对：

```bash
python3 scripts/check_preservation.py original.txt revised.txt
```

默认比较全文的数字、常见单位、引文和占位符计数。重排段落后，使用[逐条核对示例](academic-phrasebank-skill/docs/tutorial.md#离线核对)：`--claims` 要求每行是唯一编号、制表符和正文，可发现总数不变的引文互换。用 `--protect TERM` 指定区分大小写的术语，可重复传入。

退出码：`0` 表示检测到的标记计数一致，`1` 表示有差异或缺少可核对标记，`2` 表示输入错误。计数一致不代表语义一致，仍需复核否定、方向、范围和证据强度。

## 使用指南

- [中文介绍](academic-phrasebank-skill/docs/introduction.md)与[分步教程](academic-phrasebank-skill/docs/tutorial.md)：从一段 Results 开始练习。
- [技能契约](academic-phrasebank-skill/SKILL.md)：明确允许的编辑范围和交付格式。
- [参考索引](academic-phrasebank-skill/references/index.md)与[修订框架](academic-phrasebank-skill/references/revision-framework.md)：选择句组，或按层次诊断全文。

## 参考来源

参考页整理自曼彻斯特大学公开发布的 [Manchester Academic Phrasebank](https://www.phrasebank.manchester.ac.uk/about-academic-phrasebank/)。[来源清单](academic-phrasebank-skill/references/source-coverage.md)列出页面、排除项、数量和原始网址。

## 帮助与贡献

- [支持与恢复](SUPPORT.md) · [安全报告](SECURITY.md) · [变更日志](CHANGELOG.md)

## 许可证

本版本的原创软件代码（含安装器）采用 [PolyForm Noncommercial 1.0.0](LICENSE)，商业使用需另获书面授权。原创项目文档采用 [Apache License 2.0](LICENSE-APACHE)。Phrasebank 派生材料仍属于上游材料；归属与来源信息见 [NOTICE.md](NOTICE.md)。
