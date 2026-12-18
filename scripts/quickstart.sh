#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="294"
SKILL_SLUG="uxd-conversational-ai-chat-ux"
REPO_URL="https://github.com/vbc-official/uxd-conversational-ai-chat-ux.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "AI Capabilities" "Text streaming, code blocks, structured cards/tables, file uploads, or multi-step tool/agent execution."
  printf '  - %s: %s\n' "Trust & Citation Needs" "Whether responses cite documents, web URLs, or database rows requiring verification."
  printf '  - %s: %s\n' "Context & Memory Scope" "Single-turn Q&A vs. persistent multi-thread workspace with attachments."
  printf '  - %s: %s\n' "Latency & Failure Modes" "Expected time-to-first-token, tool execution delays, rate limits, and partial stream drops."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Chat workspace layout spec (thread list, message canvas, composer, optional citation drawer)."
  printf '%s\n' "2. [ ] Streaming state machine (Idle -> Thinking -> Streaming -> Stopped/Interrupted/Complete)."
  printf '%s\n' "3. [ ] Smart auto-scroll and keyboard composer interaction rules."
  printf '%s\n' "4. [ ] Citation pill, code-block copy, and mobile-accessible message action bar specs."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Design Composer & Prompt Input Ergonomics"
  printf '   - %s\n' "Support auto-growing textarea (up to ~6-8 lines before internal scroll), Shift+Enter for newline, Enter to send, and clear attachment chips."
  printf '   - %s\n' "Include 3-4 clickable starter prompts in the empty state so new users see effective ways to ask."
  printf '%s\n' "2. Specify Streaming, Thinking, and Stop Controls"
  printf '   - %s\n' "Show an immediate user message echo plus a distinct 'Thinking...' or step-status indicator before the first token arrives."
  printf '   - %s\n' "Swap the Send button to a prominent Stop button while streaming, preserving any partial output if the user cancels."
  printf '%s\n' "3. Implement Smart Auto-Scroll & Message Layout"
  printf '   - %s\n' "Auto-follow new tokens only when the viewport is pinned near the bottom; pause auto-scroll the moment the user scrolls up."
  printf '   - %s\n' "Constrain assistant prose width (~65ch-75ch) and style code blocks with language labels, syntax highlighting, and one-click Copy."
  printf '%s\n' "4. Design Inline Citations & Tool Execution Transparency"
  printf '   - %s\n' "Render compact numbered citation pills ([1], [2]) that reveal source title/snippet on hover or open a side source drawer on click."
  printf '   - %s\n' "Show collapsible tool-call pills ('Searched 4 docs', 'Ran SQL query') so users understand how the answer was produced."
  printf '%s\n' "5. Add Message Actions & Stream Recovery"
  printf '   - %s\n' "Provide hover/focus-visible action bar per response: Copy, Regenerate, Edit prompt (user turn), and Feedback (thumbs up/down)."
  printf '   - %s\n' "Handle mid-stream network drops with an inline 'Response interrupted - Retry from here' control without wiping the thread."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Scroll-Pin Rule: isPinned = (scrollHeight - scrollTop - clientHeight) <= 48px; only auto-scroll while isPinned is true."
  printf '  * %s\n' "Composer Shortcut: Enter submits (unless IME composing is active); Shift+Enter inserts newline."
  printf '  * %s\n' "Citation Verification: Every factual claim backed by retrieval should link to a specific source snippet, not just a generic domain."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
