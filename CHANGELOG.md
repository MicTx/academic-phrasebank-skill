# Changelog

This project follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and semantic versioning. Entries describe user-visible changes; internal task-package steps belong in the repository history.

## [Unreleased]

## [0.2.1] - 2026-12-29

### Fixed

- Upgrades now restore retired skill directories along with both host installations if a move fails. A retained workspace is identified for manual recovery.
- The installer refuses overlapping destinations, concurrent installs, unexpected manifest entries and non-directory or linked legacy targets.
- Installation instructions now distinguish Codex and Claude Code invocation and explain [recovery](SUPPORT.md#installation-recovery).

## [0.2.0] - 2026-12-27

### Added

- Optional offline comparison of manuscript versions. Check protected terms, numbers, common units, citations and placeholders across a document or by claim ID.
- Direct links to eight Phrasebank groups for wording decisions that affect evidence strength.

### Fixed

- The Discussion tutorial now keeps the cited comparison and the sample limitation attached to their original references.
- The editing workflow distinguishes grammar-only work from authorised corrections and checks how changes affect related claims.

## [0.1.2] - 2026-12-20

### Fixed

- Reinstalling now updates existing Codex and Claude Code copies and restores the first copy if the second update fails.
- Incomplete writing page lists no longer replace a complete reference snapshot.

### Changed

- This snapshot uses PolyForm Noncommercial 1.0.0 for original software. Commercial use requires separate written authorization. See [NOTICE.md](NOTICE.md) for documentation and upstream attribution.
- Source installations and release archives now share `skill-files.txt`. Keep this file beside the installer. Local drafts and development evaluations stay out of installed copies.
- Switched to a Chinese-primary README layout: `README.md` is now the Simplified Chinese entry point and `README.en.md` is the English edition, matching the bilingual repository description.

## [0.1.1] - 2026-10-04

### Added

- Public introduction and step-by-step tutorial for postgraduate researchers and scientists.
- Clearer documentation paths for installation, reference routing, validation, and release building.
- English and Simplified Chinese README entry points with matching language links in source and release archives.
- Repository facade polish: license and release badges, topic tags, enabled Discussions for usage questions, and a social preview source image.

### Changed

- Replaced the hand-written code of conduct with the Contributor Covenant 2.1.
- SECURITY.md now links the private `/security` reporting page directly.
- Issue-template question triage now points to the Discussions Q&A category.

## [0.1.0] - 2026-10-02

### Added

- Codex and Claude Code skill for evidence-preserving scientific manuscript editing.
- Section and rhetorical-function references derived from the public Manchester Academic Phrasebank.
- Cross-platform installer for Codex and Claude Code.
- Apache-2.0 project license, source attribution, contribution guide, security policy, and GitHub templates.

### Changed

- Standardized the project and skill name as `academic-phrasebank-skill`.
- Added deterministic user archives with SHA-256 verification.

### Fixed

- Cleaned malformed inline HTML extraction and hidden layout markers in generated references.

[Unreleased]: https://github.com/MicTx/academic-phrasebank-skill/compare/v0.2.1...HEAD
[0.2.1]: https://github.com/MicTx/academic-phrasebank-skill/compare/v0.2.0...v0.2.1
[0.2.0]: https://github.com/MicTx/academic-phrasebank-skill/compare/v0.1.2...v0.2.0
[0.1.2]: https://github.com/MicTx/academic-phrasebank-skill/compare/v0.1.1...v0.1.2
[0.1.1]: https://github.com/MicTx/academic-phrasebank-skill/compare/v0.1.0...v0.1.1
[0.1.0]: https://github.com/MicTx/academic-phrasebank-skill/releases/tag/v0.1.0
