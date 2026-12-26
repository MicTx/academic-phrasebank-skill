# Academic Phrasebank Skill

`academic-phrasebank-skill` is an evidence-preserving scientific English editor for Codex and Claude Code.

[English](README.en.md) | [简体中文](README.md)

[![License: PolyForm Noncommercial 1.0.0](https://img.shields.io/badge/license-PolyForm%20Noncommercial%201.0.0-blue.svg)](LICENSE)
[![Release](https://img.shields.io/github/v/release/MicTx/academic-phrasebank-skill)](https://github.com/MicTx/academic-phrasebank-skill/releases/latest)

It drafts, translates, restructures, diagnoses, and polishes scientific manuscripts while keeping the author's evidence, terminology, citations, and uncertainty visible.

The central rule is simple: **make the language as clear as the evidence, and no stronger.** The bundled Phrasebank supplies rhetorical patterns. It does not supply facts for a manuscript.

> [!WARNING]
> This skill improves wording and structure. It does not verify results, create references, or strengthen claims beyond the supplied evidence.

## Start here

1. Install the skill with `./install.sh`.
2. Invoke `$academic-phrasebank-skill` in a Codex or Claude Code session.
3. State the task, manuscript section, protected content, and required output.

```text
$academic-phrasebank-skill
Polish this Results paragraph. Preserve every number, citation, variable,
and uncertainty marker. Do not add interpretation or references.
```

If the problem is unclear, ask for a diagnosis first:

```text
$academic-phrasebank-skill
Diagnose this Discussion section at manuscript, section, paragraph,
sentence, and phrase levels. Do not rewrite it yet. Keep [REF] unchanged.
```

## What it protects

- Numbers, units, variables, statistical notation, sample sizes, and directions.
- Terminology, abbreviations, named methods, citations, and placeholders such as `[REF]`.
- The difference between an observation, an association, a possible mechanism, an implication, and a recommendation.
- The stated scope of the sample, design, and evidence.

The skill keeps each value and citation with its claim. A grammar-only request leaves the author's scientific position intact. When you authorise a correction or ask to narrow a claim, it checks related statements in the supplied abstract, text and captions.

The skill does not invent results, mechanisms, methods, references, or statistics. It does not turn `X`, `Smith`, or `Jones` from a Phrasebank example into a fact about a user's study.

## Compare two versions

Ask the skill to compare the original and revision claim by claim, flagging changed values, attribution or certainty without rewriting. For existing UTF-8 text files, you can also run an offline check from the skill directory with Python 3.9 or later.

```bash
python3 scripts/check_preservation.py original.txt revised.txt
```

The default check counts numbers, common units, citations and placeholders across each file. To catch swapped citations after reordering, use [`--claims` with matching IDs](academic-phrasebank-skill/docs/tutorial.md#离线核对). Put one claim per line in each file, with a unique ID, a tab and its text. Repeat `--protect TERM` for exact terms. Exit codes are 0 for matching markers, 1 for differences or missing markers and 2 for input errors. Always check negation, direction, scope and certainty separately. Ordinary editing works without Python.

## Choose the right guide

- [Introduction](academic-phrasebank-skill/docs/introduction.md) explains the skill's purpose and boundary.
- [Tutorial](academic-phrasebank-skill/docs/tutorial.md) walks through a constrained Results revision.
- [Skill contract](academic-phrasebank-skill/SKILL.md) is the execution contract used by the model.
- [Reference index](academic-phrasebank-skill/references/index.md) routes a task to the smallest useful reference file.
- [Revision framework](academic-phrasebank-skill/references/revision-framework.md) defines the multi-level revision passes.

## Installation

Run the installer from this repository or from a release archive:

```bash
./install.sh
```

Keep `skill-files.txt` and the skill directory beside the installer. Only listed files are installed. Running the installer again replaces the installed copies. After both installations succeed, it removes the legacy directories `academic-phrasebank-assistant` and `sci-academic-writing`. Back up any local edits first.

By default it installs to both Codex and Claude Code. Use separate directories for a smoke test:

```bash
test_root=$(mktemp -d)
CODEX_SKILLS_DIR="$test_root/codex" \
CLAUDE_SKILLS_DIR="$test_root/claude" \
./install.sh
```

The installable skill keeps the name `academic-phrasebank-skill`.

## Reference source

The references are generated from the public [Manchester Academic Phrasebank](https://www.phrasebank.manchester.ac.uk/about-academic-phrasebank/) published by the University of Manchester. [Source coverage](academic-phrasebank-skill/references/source-coverage.md) records the fetched pages, exclusions, counts, and source URLs.

Use a reference page as a pattern library for a rhetorical move. Adapt its frame to the user's claims; never treat its examples as evidence. See [NOTICE.md](NOTICE.md) before redistributing or modifying upstream-derived material.

## Help and contribution

- [Support](SUPPORT.md) explains what to include in a usage question or bug report.
- [Security policy](SECURITY.md) explains private vulnerability reporting.
- [Changelog](CHANGELOG.md) records public changes.

## License

Original software in this version, including the installer, uses [PolyForm Noncommercial 1.0.0](LICENSE). Commercial use requires separate written authorization. Original project documentation uses the [Apache License 2.0](LICENSE-APACHE). Phrasebank-derived material remains upstream material; attribution and source information are in [NOTICE.md](NOTICE.md).
