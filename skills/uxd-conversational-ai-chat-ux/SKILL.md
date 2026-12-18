---
name: uxd-conversational-ai-chat-ux
description: >-
  Use when: Building an AI copilot, research assistant, support chatbot, or agentic workspace UI. Designs trustworthy, responsive conversational AI interfaces covering token streaming, scroll behavior, inline citations, prompt editing, regeneration, and error/stop controls. Produces: Chat workspace layout spec (thread list, message canvas, composer, optional citation drawer). | Kích hoạt khi cần: Thiết kế giao diện Chat AI streaming, trích dẫn nguồn và điều khiển tạo lại - Thiết kế giao diện AI hội thoại đáng tin cậy và phản hồi mượt mà, xử lý luồng token streaming, tự cuộn thông minh, trích dẫn nội tuyến, sửa prompt, tạo lại câu trả lời và nút dừng..
---

# Designing Streaming AI Chat UI, Citations, and Regen/Edit Controls (Thiết kế giao diện Chat AI streaming, trích dẫn nguồn và điều khiển tạo lại)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** UI/UX & Design Systems | **Repository:** `vbc-official/uxd-conversational-ai-chat-ux`
> **VI Summary:** Thiết kế giao diện AI hội thoại đáng tin cậy và phản hồi mượt mà, xử lý luồng token streaming, tự cuộn thông minh, trích dẫn nội tuyến, sửa prompt, tạo lại câu trả lời và nút dừng.

## 1. When to Use / Khi nào kích hoạt
- Building an AI copilot, research assistant, support chatbot, or agentic workspace UI.
- Fixing jarring auto-scroll fights, missing stop-generation buttons, or opaque hallucinations in chat responses.
- Designing multi-turn message actions (copy, regenerate, edit prompt, thumbs feedback, source drawer).

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Give the user continuous control: always provide a 'Stop generating' button during streaming and an easy way to edit or retry prompts.
- Never hijack scroll if the user has scrolled up to read earlier messages; show a 'Scroll to bottom' pill instead.
- Surface provenance and uncertainty clearly via clickable inline citations, tool-call status pills, and verifiable source cards.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **AI Capabilities** | Text streaming, code blocks, structured cards/tables, file uploads, or multi-step tool/agent execution. |
| **Trust & Citation Needs** | Whether responses cite documents, web URLs, or database rows requiring verification. |
| **Context & Memory Scope** | Single-turn Q&A vs. persistent multi-thread workspace with attachments. |
| **Latency & Failure Modes** | Expected time-to-first-token, tool execution delays, rate limits, and partial stream drops. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Scroll-Pin Rule: isPinned = (scrollHeight - scrollTop - clientHeight) <= 48px; only auto-scroll while isPinned is true.
- Composer Shortcut: Enter submits (unless IME composing is active); Shift+Enter inserts newline.
- Citation Verification: Every factual claim backed by retrieval should link to a specific source snippet, not just a generic domain.

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Forcing scroll-to-bottom on every streamed token, making it impossible for users to read earlier paragraphs while generation finishes.
- [!] Discarding the partial response when the user clicks 'Stop', forcing them to re-read or re-prompt from scratch.
- [!] Hiding message action buttons (Copy, Regenerate) on touch devices because they only appear on mouse hover.

### Verification Checklist
- [ ] Chat workspace layout spec (thread list, message canvas, composer, optional citation drawer).
- [ ] Streaming state machine (Idle -> Thinking -> Streaming -> Stopped/Interrupted/Complete).
- [ ] Smart auto-scroll and keyboard composer interaction rules.
- [ ] Citation pill, code-block copy, and mobile-accessible message action bar specs.
