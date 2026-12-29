---
description: Turn a bug description into a reviewed GitHub issue
argument-hint: <bug description> [screenshot path]
---
Bug description from the tester: $ARGUMENTS

If the description is empty, ask me for it and wait.

Run these steps in order:

1. Use the ticket-planner agent to draft the ticket. Pass it the full description and any screenshot path.
2. If it returns several drafts, tell me how many bugs it found and take each one through steps 3-5 separately.
3. Use the ticket-reviewer agent on the draft.
   - NEEDS INFO: show me the questions and wait for my answers. Then send the draft and my answers to ticket-planner, and review the updated draft again.
   - DUPLICATE: show me the existing issue and stop work on this draft.
   - APPROVED: continue.
4. Show me the full approved ticket and the reviewer's notes, and ask "Open it?" If I ask for changes, make them and show me the ticket again.
5. Only after I say yes, use the ticket-opener agent with the approved ticket, and show me the issue URL.
6. If I gave a screenshot, remind me to drag it into the issue on GitHub, because it is not uploaded automatically.
