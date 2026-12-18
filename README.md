# Designing Streaming AI Chat UI, Citations, and Regen/Edit Controls (Thiết kế giao diện Chat AI streaming, trích dẫn nguồn và điều khiển tạo lại)

> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-conversational-ai-chat-ux` | **License:** MIT

- **EN:** Designs trustworthy, responsive conversational AI interfaces covering token streaming, scroll behavior, inline citations, prompt editing, regeneration, and error/stop controls.
- **VI:** **Thiết kế giao diện Chat AI streaming, trích dẫn nguồn và điều khiển tạo lại** - Thiết kế giao diện AI hội thoại đáng tin cậy và phản hồi mượt mà, xử lý luồng token streaming, tự cuộn thông minh, trích dẫn nội tuyến, sửa prompt, tạo lại câu trả lời và nút dừng.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Designing Streaming AI Chat UI, Citations, and Regen/Edit Controls** (**Thiết kế giao diện Chat AI streaming, trích dẫn nguồn và điều khiển tạo lại**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Building an AI copilot, research assistant, support chatbot, or agentic workspace UI.
- Fixing jarring auto-scroll fights, missing stop-generation buttons, or opaque hallucinations in chat responses.
- Designing multi-turn message actions (copy, regenerate, edit prompt, thumbs feedback, source drawer).

**Sample Prompts (EN / VI):**
- *"Use `uxd-conversational-ai-chat-ux` to execute Designing Streaming AI Chat UI, Citations, and Regen/Edit Controls for my current project."*
- *"Áp dụng skill `uxd-conversational-ai-chat-ux` (Thiết kế giao diện Chat AI streaming, trích dẫn nguồn và điều khiển tạo lại) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Designing Streaming AI Chat UI, Citations, and Regen/Edit Controls."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Give the user continuous control: always provide a 'Stop generating' button during streaming and an easy way to edit or retry prompts.
- Never hijack scroll if the user has scrolled up to read earlier messages; show a 'Scroll to bottom' pill instead.
- Surface provenance and uncertainty clearly via clickable inline citations, tool-call status pills, and verifiable source cards.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **AI Capabilities** | Text streaming, code blocks, structured cards/tables, file uploads, or multi-step tool/agent execution. |
| **Trust & Citation Needs** | Whether responses cite documents, web URLs, or database rows requiring verification. |
| **Context & Memory Scope** | Single-turn Q&A vs. persistent multi-thread workspace with attachments. |
| **Latency & Failure Modes** | Expected time-to-first-token, tool execution delays, rate limits, and partial stream drops. |

**Sample JSON Payload (`input.json`):**
```json
{
  "AI Capabilities": "<Text streaming, code blocks, structured cards/ta>",
  "Trust & Citation Needs": "<Whether responses cite documents, web URLs, or d>",
  "Context & Memory Scope": "<Single-turn Q&A vs. persistent multi-thread work>",
  "Latency & Failure Modes": "<Expected time-to-first-token, tool execution del>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Design Composer & Prompt Input Ergonomics
  - Support auto-growing textarea (up to ~6-8 lines before internal scroll), Shift+Enter for newline, Enter to send, and clear attachment chips.
  - Include 3-4 clickable starter prompts in the empty state so new users see effective ways to ask.

### Step 2: Specify Streaming, Thinking, and Stop Controls
  - Show an immediate user message echo plus a distinct 'Thinking...' or step-status indicator before the first token arrives.
  - Swap the Send button to a prominent Stop button while streaming, preserving any partial output if the user cancels.

### Step 3: Implement Smart Auto-Scroll & Message Layout
  - Auto-follow new tokens only when the viewport is pinned near the bottom; pause auto-scroll the moment the user scrolls up.
  - Constrain assistant prose width (~65ch-75ch) and style code blocks with language labels, syntax highlighting, and one-click Copy.

### Step 4: Design Inline Citations & Tool Execution Transparency
  - Render compact numbered citation pills ([1], [2]) that reveal source title/snippet on hover or open a side source drawer on click.
  - Show collapsible tool-call pills ('Searched 4 docs', 'Ran SQL query') so users understand how the answer was produced.

### Step 5: Add Message Actions & Stream Recovery
  - Provide hover/focus-visible action bar per response: Copy, Regenerate, Edit prompt (user turn), and Feedback (thumbs up/down).
  - Handle mid-stream network drops with an inline 'Response interrupted - Retry from here' control without wiping the thread.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Scroll-Pin Rule: isPinned = (scrollHeight - scrollTop - clientHeight) <= 48px; only auto-scroll while isPinned is true.
- Composer Shortcut: Enter submits (unless IME composing is active); Shift+Enter inserts newline.
- Citation Verification: Every factual claim backed by retrieval should link to a specific source snippet, not just a generic domain.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Forcing scroll-to-bottom on every streamed token, making it impossible for users to read earlier paragraphs while generation finishes.
- [!] Discarding the partial response when the user clicks 'Stop', forcing them to re-read or re-prompt from scratch.
- [!] Hiding message action buttons (Copy, Regenerate) on touch devices because they only appear on mouse hover.

### Verification Checklist
- [ ] Chat workspace layout spec (thread list, message canvas, composer, optional citation drawer).
- [ ] Streaming state machine (Idle -> Thinking -> Streaming -> Stopped/Interrupted/Complete).
- [ ] Smart auto-scroll and keyboard composer interaction rules.
- [ ] Citation pill, code-block copy, and mobile-accessible message action bar specs.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/uxd-conversational-ai-chat-ux.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\uxd-conversational-ai-chat-ux` (Windows) or `~/.gemini/config/plugins/uxd-conversational-ai-chat-ux` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/uxd-conversational-ai-chat-ux/` into `.agents/skills/uxd-conversational-ai-chat-ux` or `.claude/skills/uxd-conversational-ai-chat-ux`.

### Repository Layout / Cấu trúc tệp
```text
uxd-conversational-ai-chat-ux/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/uxd-conversational-ai-chat-ux/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
