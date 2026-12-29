# Academic Phrasebank Skill

`academic-phrasebank-skill` is an evidence-preserving scientific English editor for Codex and Claude Code.

[English](README.en.md) | [简体中文](README.md)

[![License: PolyForm Noncommercial 1.0.0](https://img.shields.io/badge/license-PolyForm%20Noncommercial%201.0.0-blue.svg)](LICENSE)
[![Release](https://img.shields.io/github/v/release/MicTx/academic-phrasebank-skill)](https://github.com/MicTx/academic-phrasebank-skill/releases/latest)

Draft, translate, restructure or polish a manuscript, diagnose a problem, or compare two versions. The skill keeps numbers, citations, terminology and uncertainty attached to the claims they support.

> [!WARNING]
> Phrasebank supplies patterns for writing, not evidence. The skill does not verify results or invent references. Review the facts, attribution and strength of each conclusion yourself.

## Installation

Run the installer in a trusted checkout or unpacked release. You need `sh` and common Unix utilities, but not Python for ordinary editing. Keep `install.sh`, `skill-files.txt` and `academic-phrasebank-skill/` together.

**Back up local edits before upgrading.** Installation replaces the existing copies and retires the legacy directories `academic-phrasebank-assistant` and `sci-academic-writing` after both updates succeed. Local edits are not merged.

```bash
./install.sh
```

The defaults are `~/.codex/skills/` and `~/.claude/skills/`. `CODEX_HOME` and `CLAUDE_HOME` change their parent directories. `CODEX_SKILLS_DIR` and `CLAUDE_SKILLS_DIR` set the skill roots directly and take precedence. A shared directory is updated once.

To try both installations without updating your usual directories, use a new temporary directory:

```bash
trial=$(mktemp -d) &&
CODEX_SKILLS_DIR="$trial/codex" CLAUDE_SKILLS_DIR="$trial/claude" ./install.sh &&
printf '%s\n' "$trial"
```

If installation stops, read the error first. If it mentions `.academic-phrasebank-skill.lock`, check for an active installer and follow [installation recovery](SUPPORT.md#installation-recovery). Do not delete a potential backup.

## Start here

Open a new session. Enter `$academic-phrasebank-skill` in Codex or `/academic-phrasebank-skill` in Claude Code. Name the section, permitted changes and output format, for example:

```text
Polish this Results paragraph. Preserve every number, citation, variable,
and uncertainty marker. Do not add interpretation or references.
```

If the problem is unclear, ask for a diagnosis first:

```text
Diagnose this Discussion section at manuscript, section, paragraph,
sentence, and phrase levels. Do not rewrite it yet. Keep [REF] unchanged.
```

A grammar-only edit leaves the author's scientific position intact. Supply a factual correction to check related statements in the abstract, text and captions. Do not turn an association into causation or use example names such as `X`, `Smith` or `Jones` as evidence.

## Compare two versions

Ask for a claim-by-claim comparison of values, attribution and certainty without rewriting. For existing UTF-8 files, you can also run an offline check from the skill directory with Python 3.9 or later:

```bash
python3 scripts/check_preservation.py original.txt revised.txt
```

The default check counts numbers, common units, citations and placeholders across each file. To catch swapped citations after reordering, use [`--claims` with matching IDs](academic-phrasebank-skill/docs/tutorial.md#离线核对). Put a unique ID, a tab and the claim text on each line. Repeat `--protect TERM` for exact, case-sensitive terms.

Exit codes: `0` for matching marker counts, `1` for differences or missing markers, `2` for input errors. Matching counts do not establish matching meaning. Review negation, direction, scope and certainty separately.

## Choose a guide

- [Introduction](academic-phrasebank-skill/docs/introduction.md) and [tutorial](academic-phrasebank-skill/docs/tutorial.md) (in Chinese): work through a Results revision.
- [Skill contract](academic-phrasebank-skill/SKILL.md): editing permissions and output format.
- [Reference index](academic-phrasebank-skill/references/index.md) and [revision framework](academic-phrasebank-skill/references/revision-framework.md): select a phrase group or diagnose a manuscript.

## Reference source

The references come from the University of Manchester's public [Manchester Academic Phrasebank](https://www.phrasebank.manchester.ac.uk/about-academic-phrasebank/). [Source coverage](academic-phrasebank-skill/references/source-coverage.md) lists the pages, exclusions, counts and original URLs.

## Help and contribution

- [Support and recovery](SUPPORT.md) · [Security reports](SECURITY.md) · [Changelog](CHANGELOG.md)

## License

Original software in this version, including the installer, uses [PolyForm Noncommercial 1.0.0](LICENSE). Commercial use requires separate written authorization. Original project documentation uses the [Apache License 2.0](LICENSE-APACHE). Phrasebank-derived material remains upstream material; attribution and source information are in [NOTICE.md](NOTICE.md).
