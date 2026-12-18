#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
