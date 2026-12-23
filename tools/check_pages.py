"""Checks every page of the course. No extra packages needed.   python3 tools/check_pages.py

1. Every link to a file in this repo works.
2. No page uses the old names (chapter folders, or the old repo name).
3. No lesson page is above grade 8 (Flesch-Kincaid).
4. Every lesson has the same parts, 5 new words at most, and section times that add up. All five make 120 minutes.
5. No page mentions a learner's age, or has an unfinished mark.
"""
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
MAX_GRADE = 8.0
LONG = 25
PAGES = [p for p in sorted(ROOT.rglob("*.md")) if ".git" not in p.parts]
TAUGHT = sorted(ROOT.glob("stage-*/lesson-*/README.md"))
LESSONS = [ROOT / "README.md", ROOT / "START-HERE.md", *TAUGHT]
PARTS = ["The story", "The three steps", "New words", "Your ", "Lab", "Break it, then fix it", "Checkpoint", "Stuck?",
         "Self-check", "Teach it back", "Your win"]


def prose(markdown):
    """Keep only the sentences a learner reads."""
    kept, in_code = [], False
    for line in markdown.splitlines():                                # code blocks
        if line.strip().startswith("```"):
            in_code = not in_code
        elif not in_code:
            kept.append(line)
    text = re.sub(r"<!--.*?-->|<[^>]+>", " ", "\n".join(kept), flags=re.S)   # html and markers
    text = re.sub(r"`[^`\n]*`", " it ", text)                         # inline code reads as one short word
    text = re.sub(r"!?\[([^\]]*)\]\([^)]*\)", r"\1", text)            # links keep their words
    text = re.sub(r"https?://\S+", " ", text)
    lines = []
    for line in text.splitlines():
        line = line.strip()
        if line == "":                                                # a blank line ends a paragraph
            lines.append(".")
            continue
        if line.startswith("#"):                                      # headings are labels, not sentences
            continue
        if line.startswith("|"):                                      # a table cell with 4+ words is a sentence
            cells = [c.strip(" *") for c in line.strip("|").split("|")]
            lines += [c.rstrip(".") + "." for c in cells if len(re.findall(r"[A-Za-z]+", c)) >= 4]
        elif line.startswith(("-", "*", ">", "1", "2", "3", "4", "5", "6", "7", "8", "9")):
            lines.append(line.lstrip("->*0123456789. ").rstrip(".") + ".")   # a list item ends a sentence
        else:
            lines.append(line)
    return " ".join(lines)


def syllables(word):
    word = word.lower()
    groups = re.findall(r"[aeiouy]+", word)
    count = len(groups)
    if word.endswith("e") and not word.endswith(("le", "ee")) and count > 1:
        count = count - 1
    return max(count, 1)


def measure(path):
    text = prose(path.read_text(encoding="utf-8"))
    sentences = [s for s in re.split(r"(?<=[.!?])\s+", text) if re.search(r"[A-Za-z]", s)]
    words = re.findall(r"[A-Za-z][A-Za-z']*", text)
    if not words:
        return 0.0, 0, []
    total_syllables = sum(syllables(w) for w in words)
    grade = 0.39 * len(words) / len(sentences) + 11.8 * total_syllables / len(words) - 15.59
    long = [s for s in sentences if len(re.findall(r"[A-Za-z][A-Za-z']*", s)) > LONG]
    return round(grade, 1), len(words), long


def check_lessons():
    """The same parts in every lesson, and times that add up."""
    problems, total = [], 0
    for page in TAUGHT:
        name, text = page.parent.name, page.read_text(encoding="utf-8")
        problems += [f"{name}: no part called '{part}'" for part in PARTS if f"\n## {part}" not in text]
        problems += [f"{name}: no {other}" for other in ("PRACTICE.md", "build-along.md", "start.sh", "e2e.sh")
                     if not (page.parent / other).exists()]
        if "> **Core idea:**" not in text:
            problems.append(f"{name}: no core idea")
        words = text.split("\n## New words")[1].split("\n## ")[0]
        if len(re.findall(r"^\| \*\*", words, re.M)) > 5:
            problems.append(f"{name}: more than 5 new words")
        minutes = int(re.search(r"\n## Your (\d+) minutes", text).group(1))
        if sum(map(int, re.findall(r"^\| \d\. .+ \| (\d+) min \|$", text, re.M))) != minutes:
            problems.append(f"{name}: the section times don't add up to {minutes}")
        total += minutes
    if (len(TAUGHT), total) != (5, 120):
        problems.append(f"{len(TAUGHT)} lessons and {total} minutes. The course map says 5 and 120")
    return problems


def main():
    problems = check_lessons()
    for page in PAGES:
        name, text = page.relative_to(ROOT), page.read_text(encoding="utf-8")
        for link in re.findall(r"\]\(([^)#\s]+)[^)]*\)", text):
            if "://" not in link and not (page.parent / link).exists():
                problems.append(f"{name}: broken link {link}")
        if page.name != "CHANGELOG.md":
            for old in re.findall(r"chapter-0\d-[a-z-]+|devops-for-ai-ml(?!-systems)|Module 0\d(?! has moved)", text):
                problems.append(f"{name}: old name {old}")
        if re.search(r"\b\d+[- ]year[- ]old\b(?! large dog)|\\?\[(?:ADD|VERIFY)\b", text):
            problems.append(f"{name}: mentions a learner's age, or has an unfinished mark")
    print("  grade  page")
    for page in LESSONS:
        grade, _, _ = measure(page)
        print(f"  {grade:5.1f}  {page.relative_to(ROOT)}")
        if grade > MAX_GRADE:
            problems.append(f"{page.relative_to(ROOT)}: grade {grade}, above {MAX_GRADE:.0f}")
    print()
    for problem in problems:
        print(f"  [MISS] {problem}")
    print(f"{len(problems)} to fix." if problems else f"All {len(PAGES)} pages are OK.")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
