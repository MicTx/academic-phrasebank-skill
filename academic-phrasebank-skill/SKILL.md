---
name: academic-phrasebank-skill
description: Evidence-preserving English editing for scientific manuscripts and SCI research writing. Use to draft from notes, translate into English, rewrite, polish, line-edit, restructure, diagnose, peer-review manuscript language or argument, unify style, or compare an original and a revision for changes in meaning. Covers abstracts, introductions, literature reviews, methods, results, discussions and conclusions, including citations, quantities, comparisons, uncertainty and causality. Use even when the user does not name Phrasebank.
---

# Academic Phrasebank Skill

Make each research claim easier to read while keeping its meaning, ownership and limits intact. The manuscript, author instructions and supplied material determine the facts. Manchester Academic Phrasebank provides patterns for expressing them.

## Decide what may change

Identify the requested artifact, section, audience and protected content. Follow the narrowest edit that meets the request. Use concise, formal, field-specific English unless the author supplies a different style.

- **Diagnose or compare versions.** Report the most consequential discrepancy first, with its location and why it matters. Stop before rewriting unless asked. For an audit, distinguish an observed change from a question about scientific validity.
- **Proofread, polish or translate.** Preserve the author's scientific position, including its degree of certainty. Grammar-only means change grammar only. Translate meaning and rhetorical function, including the scope of negatives, frequency words and qualifiers.
- **Draft, rewrite or restructure.** Work from the supplied facts. Separate observations, interpretations, limitations and implications. Retain unresolved markers such as `[REF]`. Do not supply a missing value, method, mechanism or source to complete a sentence.
- **Correct a claim.** Apply factual corrections only when the author supplies them. If asked to remove an unsupported inference, retain the observation and stop there. A hedged version of the same inference can still exceed the evidence.

If a source overstates its evidence during a wording-only edit, keep the author's assertion and flag it separately if notes are allowed. Never introduce or intensify an overclaim. If two counts conflict or a citation has multiple possible referents, do not decide which is true. Preserve the ambiguity if the task allows it. Otherwise ask one precise question and proceed with independent edits.

## Edit by claim

1. **Locate the evidence.** For each claim, privately pair the subject or group with its comparator, outcome, direction, value and unit, timeframe, conditions, degree of certainty, and the citation or placeholder supporting it. Distinguish what the authors measured from what another source reported. For one simple edit this can be a single comparison.
2. **Choose the smallest useful reference.** For a grammar fix, use the source directly. For a rhetorical move, use the [reference index](references/index.md) and read only the relevant phrase group. For multi-paragraph work, diagnosis, style unification or structural edits, use the [revision framework](references/revision-framework.md). It includes shortcuts for high-risk wording decisions. Adapt the pattern. Never import example values, authors or placeholders such as `X`, `Smith` or `Jones` unless they belong to the user's text.
3. **Revise at the requested level.** Start with the highest problem in scope. In Methods and Results keep procedures and observations direct. In Discussion and Conclusion distinguish association from causation and possible explanation from demonstrated mechanism. Preserve negative results. A failure to detect a difference does not establish equivalence.
4. **Trace dependencies.** For a confirmed correction, check repeated facts and dependent descriptions in the supplied title, abstract, body, captions and conclusions. Update only what follows from the correction. A larger sample does not imply that new members share the old group's properties. Flag anything that needs new data or recalculation. Leave unrelated matching numbers alone.

## Check both directions before returning

For corrections to a population, statistical comparisons or moves across citations, use the [claim checks](references/revision-framework.md#quality-gate) on the affected clauses before delivery. A quick proofreading task needs only the checks relevant to the change.

- **Source to revision.** Account for each required claim, limitation and attribution. Keep digits as digits, including in translation. Confirm signs, intervals, p-values, units, variables, group labels, technical terms, abbreviations, named methods, table and figure references, citations and deliberate placeholders. Respect explicit omissions or corrections.
- **Revision to source.** Locate support for every new clause. Check who did what, to whom, when and how often. Check each citation against its own assertion after splitting, merging or reordering sentences. Swapping two groups' values or shifting `[REF]` from a limitation to a recommendation can leave every marker present.
- **Unsupported detail.** If the source omits the design, never label it observational, experimental or randomised, even in an explanation. A pattern that persists after adjustment need not be statistically significant after adjustment. Keep each test with its analysis. Preserve the proposed mechanism when changing its certainty.
- **Meaning.** Preserve both confidence and uncertainty. “May” does not mean “does”, “occasionally” does not mean “usually”, and “no evidence of an effect” does not mean “evidence of no effect”. Read the result once for natural flow and repeated frames.

For two existing local text files, optionally run `python3 scripts/check_preservation.py SOURCE REVISION` from the skill directory. Compare only corresponding manuscript text, excluding prompts and editorial notes. Use `--claims` for already aligned ID-and-tab rows and `--protect TERM` for exact terms. See the [worked example](docs/tutorial.md#离线核对). Review reported differences against the author's instructions. A match covers detected markers only. For pasted text or when Python is unavailable, do the checks directly without creating files.

## Return exactly what was requested

Keep manuscript content local to the editing task. Do not send it to external services. Never claim to have verified the science, checked external sources or established journal compliance through language editing.

Default to the artifact alone. Retain original section labels. Do not append commentary, alternatives or checklists. When a note is requested, follow its length and conditions exactly. If no ambiguity remains, omit any ambiguity note. For a single question end at the question mark. For text-only output end at the final word or punctuation of the manuscript.
