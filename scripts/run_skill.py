#!/usr/bin/env python3
"""Python runner and input validator for uxd-conversational-ai-chat-ux."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "294",
  "slug": "uxd-conversational-ai-chat-ux",
  "title": "Designing Streaming AI Chat UI, Citations, and Regen/Edit Controls",
  "description": "Designs trustworthy, responsive conversational AI interfaces covering token streaming, scroll behavior, inline citations, prompt editing, regeneration, and error/stop controls.",
  "category": "UI/UX & Design Systems",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "AI Capabilities",
      "detail": "Text streaming, code blocks, structured cards/tables, file uploads, or multi-step tool/agent execution."
    },
    {
      "field": "Trust & Citation Needs",
      "detail": "Whether responses cite documents, web URLs, or database rows requiring verification."
    },
    {
      "field": "Context & Memory Scope",
      "detail": "Single-turn Q&A vs. persistent multi-thread workspace with attachments."
    },
    {
      "field": "Latency & Failure Modes",
      "detail": "Expected time-to-first-token, tool execution delays, rate limits, and partial stream drops."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Design Composer & Prompt Input Ergonomics",
      "actions": [
        "Support auto-growing textarea (up to ~6-8 lines before internal scroll), Shift+Enter for newline, Enter to send, and clear attachment chips.",
        "Include 3-4 clickable starter prompts in the empty state so new users see effective ways to ask."
      ]
    },
    {
      "stepTitle": "Specify Streaming, Thinking, and Stop Controls",
      "actions": [
        "Show an immediate user message echo plus a distinct 'Thinking...' or step-status indicator before the first token arrives.",
        "Swap the Send button to a prominent Stop button while streaming, preserving any partial output if the user cancels."
      ]
    },
    {
      "stepTitle": "Implement Smart Auto-Scroll & Message Layout",
      "actions": [
        "Auto-follow new tokens only when the viewport is pinned near the bottom; pause auto-scroll the moment the user scrolls up.",
        "Constrain assistant prose width (~65ch-75ch) and style code blocks with language labels, syntax highlighting, and one-click Copy."
      ]
    },
    {
      "stepTitle": "Design Inline Citations & Tool Execution Transparency",
      "actions": [
        "Render compact numbered citation pills ([1], [2]) that reveal source title/snippet on hover or open a side source drawer on click.",
        "Show collapsible tool-call pills ('Searched 4 docs', 'Ran SQL query') so users understand how the answer was produced."
      ]
    },
    {
      "stepTitle": "Add Message Actions & Stream Recovery",
      "actions": [
        "Provide hover/focus-visible action bar per response: Copy, Regenerate, Edit prompt (user turn), and Feedback (thumbs up/down).",
        "Handle mid-stream network drops with an inline 'Response interrupted - Retry from here' control without wiping the thread."
      ]
    }
  ],
  "rules": [
    "Scroll-Pin Rule: isPinned = (scrollHeight - scrollTop - clientHeight) <= 48px; only auto-scroll while isPinned is true.",
    "Composer Shortcut: Enter submits (unless IME composing is active); Shift+Enter inserts newline.",
    "Citation Verification: Every factual claim backed by retrieval should link to a specific source snippet, not just a generic domain."
  ],
  "pitfalls": [
    "Forcing scroll-to-bottom on every streamed token, making it impossible for users to read earlier paragraphs while generation finishes.",
    "Discarding the partial response when the user clicks 'Stop', forcing them to re-read or re-prompt from scratch.",
    "Hiding message action buttons (Copy, Regenerate) on touch devices because they only appear on mouse hover."
  ],
  "checklist": [
    "Chat workspace layout spec (thread list, message canvas, composer, optional citation drawer).",
    "Streaming state machine (Idle -> Thinking -> Streaming -> Stopped/Interrupted/Complete).",
    "Smart auto-scroll and keyboard composer interaction rules.",
    "Citation pill, code-block copy, and mobile-accessible message action bar specs."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
