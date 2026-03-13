# Task Management System

This project uses a file-based task management system in `/tasks`. Read this before starting any work session.

## Working Rules
1. **Do not commit or push** until the user explicitly asks for it.
2. **Do not run builds** unless the user requests it.
3. Always review changes with the user before committing.

## Initialization

If `/tasks/current.md` doesn't exist, create this structure before proceeding. If the structure already exists, use the existing files rather than recreating them.

```
/tasks
  current.md
  backlog.md
  /plans/
  /notes/
  /logs/
  /specs/
```

**current.md:**
```markdown
# Current Tasks

## High Priority



## Normal



## Waiting

```

**backlog.md:**
```markdown
# Backlog

Items here are parked — not forgotten, just not active. Review periodically to pull into `current.md`.

## Ideas



## Someday/Maybe



## On Hold

```

## File Structure

```
/tasks
  current.md      # Active task queue — your primary working file
  backlog.md      # Parked items, ideas, lower priority
  /logs
    YYYY-MM-DD-{description}.md # Complete session logs (tasks + changes + QA)
  /notes
    {topic}.md    # Research, context, reference material
  /plans
    {task}.md     # Detailed plans for complex multi-step work
  /specs
    {feature}.md  # What shipped features do — current behavior, rules, access
```

### Naming Conventions

**Logs** use date-first naming (`YYYY-MM-DD-{description}.md`):
- Chronological records of completed work
- Lookup is "what did we do on X date"
- Never edited after creation

**Plans, Notes, and Specs** use topic-first naming (`{topic}.md`):
- Living documents updated over time
- Lookup is "what's the plan for X" or "what do we know about Y"
- Add date context inside the file header, not the filename:

```markdown
# Topic Name
*Created: 2026-01-10 | Updated: 2026-01-14*

## Content
...
```

## Starting a Session

1. Read `current.md` to understand active work
2. Check if there's a `/plans` file for any in-progress complex task
3. Ask what to focus on, or suggest based on priorities marked in the file

## Task Format in current.md

Each task gets a `###` heading with a descriptive title and tags, followed by checkbox items for the work:

```markdown
## High Priority

### Task Title #tag1 #tag2
- [ ] Main task or goal
  - Context: any relevant notes
  - Blocked: reason (if blocked)
  - See: [[notes/topic]] or [[plans/task]] (if linked)
  - Sub-tasks:
    - [ ] Sub-task 1
    - [ ] Sub-task 2

## Normal

### Another Task Title #tag
- [ ] Task description
  - Context: background info

## Waiting

### Blocked Task #tag
- [ ] Task waiting on external input
  - Waiting on: person/thing
```

Use `#tags` for categorization (e.g., #bug, #feature, #refactor, #ui, #api, #infra).

## Working on Tasks

### Quick tasks (< 15 min, straightforward)
Just do them. Update `current.md` when complete:
```markdown
### Task Title #tag
- [x] Task description ✓
  - Commit: `abc1234`
  - Brief description of fix/change
```

### Medium tasks (15-60 min, some complexity)
- Work directly, but log findings to `/notes/{topic}.md` if producing reusable research
- Update task status as you progress

### Complex tasks (> 1 hour, multi-step, or ambiguous)
Create a plan file before starting. **Research before planning** — read the relevant code and write findings into the plan's Research section before defining phases or approach. Do not plan based on assumptions.

```markdown
# {Task Name}
*Created: YYYY-MM-DD | Updated: YYYY-MM-DD*

## Goal
One sentence: what does "done" look like?

## Research
Key findings from codebase analysis before planning. Read the relevant code — don't assume.
- How the existing system works: ...
- Files involved: ...
- Patterns to follow: ...
- Constraints or gotchas discovered: ...

## Phases
- [x] Phase 1: Research (CURRENT)
- [ ] Phase 2: Plan approach
- [ ] Phase 3: Implementation
- [ ] Phase 4: Verify/test

## Implementation Checklist
- Mark each phase/task complete in this plan as you finish it
- Don't add unnecessary comments, docs, or type annotations to unchanged code
- Don't stop between phases unless blocked

## Current Status
What's happening right now, blockers, next action.

## Notes
Running log of decisions, findings, issues encountered.
```

Update the plan file after completing each phase. Re-read it before major decisions to maintain goal focus.

## Creating Notes

Use `/notes/{topic}.md` for:
- Research that might be referenced again
- Technical findings, API docs, code patterns
- Context that shouldn't live in a task description

Format:
```markdown
# {Topic}
*Created: YYYY-MM-DD | Updated: YYYY-MM-DD*

## Summary
Brief overview.

## Details
The actual content.

## Sources
Links, references.

## Related
[[other-notes]], tasks this connects to
```

## Specs

Use `/specs/{feature}.md` to document what a shipped feature does — not the task history, just the current behavior. Not every task gets a spec — only features with rules worth remembering.

**When to write one:** After a feature ships, pull the requirements out of the completed task and distill them into a spec.

**When to update one:** When a later task changes the behavior of an existing feature.

Format:
```markdown
# {Feature Name}
*Last updated: YYYY-MM-DD*

## What it does
Plain English summary.

## Rules
- Bullet points describing behavior, limits, edge cases
- Things that aren't obvious from the UI

## Access
Who can use it, plan restrictions, permissions.
```

Sections are flexible — use whatever headings fit the feature (e.g., `## Triggers`, `## Not yet implemented`). Keep it short and factual.

## Completing Tasks

When a task is done:
1. Mark complete in `current.md` with details:
```markdown
### Task Title #tag
- [x] Task description ✓
  - Commit: `abc1234`
  - Root cause: what caused the issue (for bugs)
  - Fix: what was changed
  - Files changed: list of files
```
2. If it generated useful output, note where: `→ output in /notes/topic.md`
3. If the completed task defines feature behavior with rules, triggers, or limits, create or update a spec in `/specs/{feature}.md`
4. When `current.md` gets long (15+ completed tasks), archive to `/logs/YYYY-MM-DD-{description}.md`

## End of Session

When wrapping up or when asked to "close out" / "end session" / "wrap up":

1. Create `/logs/YYYY-MM-DD-{description}.md` with a brief description of the session focus:

```markdown
# YYYY-MM-DD - {Description}

## Completed
- Task 1 ✓
- Task 2 ✓

## In Progress
- Task 3 — status note

## Blocked
- Task 4 — why

## Commits
- **abc1234** - fix: description
- **def5678** - feat: description

## Changes
What was changed and why. Root cause analysis for bugs.

## QA Test Plan
### Feature/fix name
1. Step one
2. Step two
3. Expected: result

## Notes
Session observations, deployment requirements, env var changes.
```

2. Move completed tasks out of `current.md` (they now live in the log)
3. Update any in-progress task status

If multiple sessions happen on the same day, create separate log files with different descriptions (e.g., `2026-01-12-workspace-ux.md` and `2026-01-12-billing-fixes.md`).

## Shipping Tasks

When the user runs `ship {task}`:

1. Run `git status` and `git diff` to review what will be committed.
2. Stage relevant files (prefer specific files over `git add -A`).
3. Draft a commit message based on the changes and present it for approval.
4. Commit and push to the current branch.
5. Mark the task complete in `current.md` with the commit hash and a brief summary of changes.

The `ship` command counts as explicit permission to commit and push.

## Adding New Tasks

When new tasks come up during work:
- Quick capture: add to bottom of appropriate section in `current.md`
- If it's not urgent, add to `backlog.md` instead
- If unsure about priority, ask

## Signals That Trigger Plan Files

Create a `/plans/{task}.md` when:
- Task requires research before implementation
- Multiple distinct phases or steps
- Ambiguity about what "done" means
- Task will span multiple sessions
- Significant risk of going off-track

Do NOT create plan files for:
- Bug fixes with clear reproduction steps
- Simple feature additions
- Administrative tasks
- Anything that's obviously < 30 min

## Re-reading State

Before making significant decisions (architectural choices, major refactors, starting new phases), re-read:
1. The relevant `/plans/{task}.md` if one exists
2. `current.md` to check priorities haven't shifted

This prevents goal drift during long sessions.

## Commands

These are shorthand you can use:

- "status" → Read `current.md`, summarize active work
- "plan {task}" → Create a `/plans/{task}.md` file
- "note {topic}" → Create or update `/notes/{topic}.md`
- "done {task}" → Mark task complete in `current.md`
- "ship {task}" → Commit, push, and mark task complete with commit hash
- "wrap up" → Run end-of-session routine, move completed tasks to log
- "triage" → Review `current.md`, suggest priority order
