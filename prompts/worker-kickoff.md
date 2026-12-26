Read ../../AGENTS.md first and follow every rule strictly.

Target repo: <owner/repo>
Target issue: #<number> (<issue-url>)
Machine: local

1. Check ../../queue.md and confirm no open or merged PR already fixes this issue.
2. Use /poteto-mode and how to understand the codebase conventions.
3. Write a failing test (tdd) before editing production code.
4. Implement the minimal fix, run the repo tests and lint, and run unslop on git diff.
5. STOP before pushing or opening a PR. Show the verification report and a PR draft.
