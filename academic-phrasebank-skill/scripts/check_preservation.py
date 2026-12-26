#!/usr/bin/env python3
"""Compare protected markers in two UTF-8 texts, offline and read-only."""

from __future__ import annotations

import argparse
from collections import defaultdict
import json
from pathlib import Path
import re
import sys


# Match compound markers first. A citation year or DOI must not also be a result.
SURNAME = r"[A-ZÀ-ÖØ-Þ][a-zA-ZÀ-ÖØ-öø-ÿ'’\-]+"
YEAR = r"(?:18|19|20)[0-9]{2}[a-z]?"
AUTHOR_YEAR = (
    rf"(?<![A-Za-z]){SURNAME}(?:\s+et al\.?|\s+(?:&|and)\s+{SURNAME})?"
    rf"(?:\s*\({YEAR}\)|,\s*{YEAR}\b)"
)
CITATION = (
    rf"{AUTHOR_YEAR}"
    r"|\[\s*[0-9]+(?:\s*[,;–-]\s*[0-9]+)*\s*\]"
    r"|\\(?:cite[pt]?|parencite|autocite|textcite)\{[^{}\n]+\}"
    r"|10\.[0-9]{4,9}/[-._;()/:A-Za-z0-9]*[A-Za-z0-9]"
)
PLACEHOLDER = r"\[(?:REF(?:[ _-]?[0-9]+)?|CITATION NEEDED|AUTHOR|YEAR)\]"

DECIMAL = r"(?:(?:[0-9]{1,3}(?:,[0-9]{3})+|[0-9]+)(?:\.[0-9]+)?|\.[0-9]+)"
POWER = r"(?:\^[+−-]?[0-9]+|[⁻⁺]?[⁰¹²³⁴⁵⁶⁷⁸⁹]+)"
NUMBER = rf"(?:[+−±-]\s*)?{DECIMAL}(?:[eE][+−-]?[0-9]+|\s*×\s*10{POWER})?"
STAT = r"(?<![A-Za-z])(?:[pPnNrRtFβ]|R²|χ²|OR|RR|HR|SD|SE|RMSE)"
OP = r"(?:[<>]=|[<>≤≥=≈])"
UNIT = r"(?:[kcmµμnu]?m|[kmµμnu]?g|[mµμnu]?L|[mµμn]?s|min|h|[kM]?Hz|[kM]?Pa|mmHg|[mµμn]?mol|°[CF]|K)[²³]?"
QUANTITY = (
    rf"(?:(?:{STAT}\s*)?{OP}\s*|(?<![A-Za-z])CI\s+)?"
    rf"{NUMBER}(?:\s*[-–±]\s*{NUMBER})?"
    rf"(?:\s*(?P<unit>%|‰|{UNIT}(?:/{UNIT})?(?![A-Za-z])))?"
)
MARKER = re.compile(
    rf"(?P<citation>{CITATION})|(?P<placeholder>{PLACEHOLDER})|(?P<quantity>{QUANTITY})"
)
LIMIT = "Compare direction, attribution, scope and certainty manually, even when markers match."


def normalise(match: re.Match) -> str:
    if match.lastgroup != "quantity":
        return match.group()
    # Ignore typography around operators and units, never round or convert.
    value = "".join(match.group().split()).replace("−", "-")
    unit = match.group("unit")
    if unit and unit not in ("%", "‰"):
        return value[:-len(unit)] + " " + unit
    return value


def read_text(path: str) -> str:
    data = sys.stdin.buffer.read() if path == "-" else Path(path).read_bytes()
    text = data.decode("utf-8-sig")
    if not text.strip() or "\x00" in text:
        raise ValueError(f"{path}: expected nonempty UTF-8 text")
    return text


def inventory(text: str, claims: bool, terms: dict[str, re.Pattern]) -> dict:
    """Keep every occurrence, including repeats on the same line."""
    markers = defaultdict(list)
    for line_no, line in enumerate(text.splitlines(), 1):
        if not line.strip():
            continue
        claim = None
        if claims:
            fields = line.split("\t")
            if (len(fields) != 2 or not re.fullmatch(r"[\w.:-]+", fields[0])
                    or not fields[1].strip()):
                raise ValueError(f"line {line_no}: expected ID<TAB>claim text")
            claim, line = fields
            key = (claim, "claim", claim)
            if key in markers:
                raise ValueError(f"line {line_no}: duplicate claim ID")
            markers[key].append(line_no)
        for match in MARKER.finditer(line):
            markers[claim, match.lastgroup, normalise(match)].append(line_no)
        for term, pattern in terms.items():
            for _ in pattern.finditer(line):
                markers[claim, "term", term].append(line_no)
    return markers


def compare(source: str, revision: str, claims: bool, protect: list[str]) -> dict:
    terms = {}
    for term in protect:
        if not term.strip() or "\n" in term or "\r" in term:
            raise ValueError("--protect requires a nonempty single-line term")
        left = r"(?<![A-Za-z0-9_])" if term[0].isalnum() else ""
        right = r"(?![A-Za-z0-9_])" if term[-1].isalnum() else ""
        terms[term] = re.compile(left + re.escape(term) + right)
    before = inventory(source, claims, terms)
    after = inventory(revision, claims, terms)
    if set(terms) - {value for _, kind, value in before if kind == "term"}:
        raise ValueError("a --protect term is absent from the source (case sensitive)")

    changes = []
    for key in sorted(before.keys() | after.keys()):
        original = before.get(key, [])
        revised = after.get(key, [])
        if len(original) != len(revised):
            claim, kind, value = key
            changes.append(dict(claim=claim, kind=kind, value=value,
                                source_lines=original, revision_lines=revised))

    def count(items):
        return sum(len(lines) for (_, kind, _), lines in items.items() if kind != "claim")

    # IDs provide alignment, not evidence. Surface pairs with nothing to compare.
    paired_ids = {claim for claim, kind, _ in before.keys() & after.keys() if kind == "claim"}
    marked = {claim for claim, kind, _ in before.keys() | after.keys() if kind != "claim"}
    unmarked = sorted(paired_ids - marked)
    source_count, revision_count = count(before), count(after)
    if not changes and not source_count:
        status = "no_markers"
    elif changes or unmarked:
        status = "review"
    else:
        status = "markers_match"
    return dict(status=status, source_count=source_count, revision_count=revision_count,
                changes=changes, unmarked_claims=unmarked, reminder=LIMIT)


def display(report: dict) -> None:
    def lines(numbers):
        return ", ".join(map(str, numbers)) or "absent"

    message = {
        "markers_match": "Marker counts match",
        "review": "Review required",
        "no_markers": "No markers detected",
    }[report["status"]]
    print(f"{message} (source {report['source_count']}, revision {report['revision_count']}).")
    if report["unmarked_claims"]:
        print("No markers in claims: " + ", ".join(report["unmarked_claims"]))
    for change in report["changes"]:
        label = f"[{change['claim']}] " if change["claim"] else ""
        print(f"{label}{change['kind']} {change['value']!r}: "
              f"source lines {lines(change['source_lines'])}, "
              f"revision lines {lines(change['revision_lines'])}")
    print(LIMIT)


def main() -> int:
    parser = argparse.ArgumentParser(
        description=__doc__, epilog="Exit 0: marker counts match. 1: review or no markers. 2: input error.",
    )
    parser.add_argument("source", help="source file, or - for stdin")
    parser.add_argument("revision", help="revised file, or - for stdin")
    parser.add_argument("--claims", action="store_true", help="match ID<TAB>text rows by ID")
    parser.add_argument("--protect", action="append", default=[], metavar="TERM",
                        help="also compare this literal, case-sensitive term (repeatable)")
    parser.add_argument("--json", action="store_true", help="write structured results to stdout")
    args = parser.parse_args()
    if args.source == args.revision == "-":
        parser.error("only one input may use stdin")
    try:
        report = compare(read_text(args.source), read_text(args.revision), args.claims, args.protect)
    except (OSError, ValueError) as error:
        parser.error(str(error))
    if args.json:
        print(json.dumps(report, ensure_ascii=False))
    else:
        display(report)
    return 0 if report["status"] == "markers_match" else 1


if __name__ == "__main__":
    raise SystemExit(main())
