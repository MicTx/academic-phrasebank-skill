# Support

## Installation recovery

If a command fails, keep the error and the paths it reports. Do not rerun the installer while another copy is running. It stages both hosts before replacing either one. A failed swap normally restores both hosts, including their legacy directories.

- **Invalid source or manifest:** use a complete, trusted extraction with the installer, `skill-files.txt` and skill directory together. Do not add local drafts to the list.
- **Unsafe destination:** choose independent skill roots or one shared root, not a path inside the source, an installed copy, a legacy directory or a lock. The installer does not replace links or ordinary files at managed destinations.
- **Lock exists / retained backup:** `.academic-phrasebank-skill.lock/` is both a lock and a workspace in each affected root. First confirm the installer has stopped. Copy the entire workspace and any live skill directories somewhere safe. Inspect both hosts. `previous/` holds the prior skill if moved; directories named `academic-phrasebank-assistant` or `sci-academic-writing` hold retired copies. `next/` is staging, not a backup.
- **Restoration failed or the process was killed:** after saving copies, move any conflicting new target aside. Restore `previous/` as `academic-phrasebank-skill/` and return any retired directories to their original names. Never move a backup into an existing directory. If you cannot identify the old version, keep all copies and ask for help.
- **Installation committed; cleanup incomplete:** both new copies are live. Verify them before moving the leftover workspace.

Once the installer has stopped and you have verified the restored or new copies, move any remaining lock directory out of the skill root before retrying. Keep your saved copies until a fresh installation and a new session work.

**中文提示：** 遇到锁或保留备份的提示，先确认没有安装进程，再把两端的锁目录和现有技能完整备份到其他位置。`previous/` 是旧技能，`next/` 是暂存副本。恢复时先移开冲突目录，再将 `previous/` 改回 `academic-phrasebank-skill/`，旧名称目录按原名放回。若提示已提交但清理失败，应先验证新副本。确认安装已停止且副本可用后，将残留锁目录移出技能根目录再重试。不确定时不要删除或覆盖任何副本。

## Usage questions

Start with the [Chinese README](README.md), [English README](README.en.md) or [tutorial](academic-phrasebank-skill/docs/tutorial.md). Ask remaining questions in [Discussions Q&A](https://github.com/MicTx/academic-phrasebank-skill/discussions/categories/q-a). Include a minimal redacted prompt, the relevant section, what you expected and what happened.

## Bug reports

Use the [bug report form](https://github.com/MicTx/academic-phrasebank-skill/issues/new?template=bug_report.yml) for reproducible defects. Include the release or commit, operating system, host, steps and redacted errors. Never post credentials, private paths, backups or confidential manuscript text.

## Security reports

Report suspected vulnerabilities privately as described in [SECURITY.md](SECURITY.md), not in a public issue or discussion.
