# AI Tasks

A file-based task management system for AI coding assistants. Gives Claude Code (and similar tools) a structured way to track work across sessions — no external tools, just markdown files in your repo.

## What it does

- Maintains a prioritized task queue (`current.md`) and backlog (`backlog.md`)
- Creates session logs so work history survives across conversations
- Triggers plan files for complex multi-step work
- Provides shorthand commands (`status`, `wrap up`, `plan {task}`, etc.)
- Adds a `ship` command to commit, push, and mark tasks done in one step

## File structure

```
/tasks
  CLAUDE.md          # The system spec (Claude reads this automatically)
  current.md         # Active task queue — the primary working file
  backlog.md         # Parked items, ideas, lower priority
  /logs/             # Immutable session logs (YYYY-MM-DD-description.md)
  /notes/            # Research, context, reference material (living docs)
  /plans/            # Detailed plans for complex tasks (living docs)
  /specs/            # What shipped features do — current behavior, rules, access
```

## Setup

### 1. Copy `tasks/` into your project

```bash
cp -r tasks/ /path/to/your/project/tasks/
```

Or clone this repo and copy the folder manually.

### 2. Add to your `.gitignore`

The tasks directory is local working state — you generally don't want it committed:

```gitignore
# tasks
/tasks/
```

### 3. Wire it up in your project's `CLAUDE.md`

Add this to your project's `CLAUDE.md` (create one if you don't have one):

```markdown
## Task Management

Read and follow [`/tasks/CLAUDE.md`](./tasks/CLAUDE.md) for task management workflows.

Common shorthands:
- `status` → Read `tasks/current.md`, summarize active work
- `wrap up` → Run the end-of-session routine from `tasks/CLAUDE.md`
```

### 4. Start a session

Open Claude Code in your project. It will read `tasks/CLAUDE.md` and initialize the file structure on first run. Say `status` to see where things stand, or just start working.

> **To uninstall**, delete the `/tasks/` directory and remove the `/tasks/` line from `.gitignore`. There's nothing else to clean up.

## How it works

### Session lifecycle

1. **Start** — Claude reads `current.md`, checks for in-progress plans, asks what to focus on
2. **Work** — Tasks are tracked with checkboxes in `current.md`
3. **Ship** — Say `ship {task}` to commit, push, and mark a task done
4. **Wrap up** — Say `wrap up` and Claude creates a dated log file, archives completed tasks

### Task sizing

| Size | What to do |
|------|-----------|
| Quick (< 15 min) | Just do it, update `current.md` when done |
| Medium (15-60 min) | Work directly, log findings to `/notes/` if useful |
| Complex (> 1 hour) | Create a `/plans/{task}.md` before starting |

### Commands

These are shorthands you can use in conversation:

- `status` — Summarize active work ("status" → here's what's on your plate)
- `plan {task}` — Create a plan file ("plan auth-refactor" → creates `/plans/auth-refactor.md`)
- `note {topic}` — Create or update a note ("note redis-caching" → creates `/notes/redis-caching.md`)
- `done {task}` — Mark a task complete ("done csv-export" → checks it off in `current.md`)
- `ship {task}` — Commit, push, and mark done ("ship csv-export" → stages, commits, pushes, marks complete)
- `wrap up` — Archive the session (creates a dated log, moves completed tasks out of `current.md`)
- `triage` — Suggest priority order for tasks in `current.md`

## Example session

Here's what a typical session looks like in practice.

**You open Claude Code and say:** `status`

Claude reads `current.md` and responds with something like:

> You have 2 high-priority tasks and 1 in waiting. The auth refactor plan is mid-phase-2. Want to pick up there?

**Your `current.md` might look like:**

```markdown
# Current Tasks

## High Priority

### Auth middleware refactor #refactor #api
- [ ] Replace session token storage
- [ ] Update middleware chain
- [ ] Migration script
- **Plan:** [/plans/auth-refactor.md](./plans/auth-refactor.md)

### Fix CSV export timeout #bug
- [ ] Profile query performance
- [ ] Add streaming response

## Normal

### Add dark mode toggle #ui #feature
- [ ] Wire up theme context

## Waiting

### Upgrade to React 19
- Blocked on component library support
```

**After working, you say:** `wrap up`

Claude creates a log file like `/logs/2026-03-13-auth-refactor.md`:

```markdown
# 2026-03-13 - Auth refactor phase 2

## Completed
- Replaced session token storage with encrypted cookies
- Updated 3 middleware files

## In Progress
- Migration script (70% done, needs rollback logic)

## Commits
- abc1234 refactor: replace session token storage
- def5678 refactor: update middleware chain

## Notes
Found that the old middleware was also handling rate limiting —
split that into its own middleware to keep concerns separate.
```

Completed tasks are removed from `current.md`, and the next session picks up right where you left off.

## Should I commit the tasks directory?

The install script adds `/tasks/` to `.gitignore` by default. This treats tasks as **local working state** — your personal scratchpad that doesn't clutter the repo.

But there are good reasons to commit it:

- **Solo projects** — your task history *is* the project log, and it's useful to have in version control
- **Team visibility** — if you want collaborators to see what's in progress or how decisions were made
- **Onboarding** — new contributors can read past session logs and plans to understand context

If you want to commit your tasks, just remove `/tasks/` from `.gitignore`. The files are plain markdown — they diff cleanly and won't cause merge issues in practice.

## Compatibility

The spec file is named `CLAUDE.md` because Claude Code reads it automatically. Other tools need minor adaptation:

| Tool | What to do |
|------|-----------|
| [Claude Code](https://docs.anthropic.com/en/docs/claude-code) | Works out of the box — reads `tasks/CLAUDE.md` automatically |
| [Cursor](https://cursor.sh) | Copy the spec content into `.cursorrules` or include via project settings |
| [Windsurf](https://windsurf.com) | Rename to `AGENTS.md` or reference from your Windsurf config |
| [Codex](https://openai.com/codex) | Rename to `AGENTS.md` — Codex reads this by convention |

The spec itself is tool-agnostic. Only the filename matters for auto-discovery.

## Customization

The system is just markdown files — adapt it to your workflow:

- Edit `tasks/CLAUDE.md` to change rules, add your own shorthands, or adjust task format
- Modify templates in `_templates/` to match your preferences
- Add project-specific rules to the Working Rules section as you discover what works for your workflow

## Contributing

See [CONTRIBUTING.md](./CONTRIBUTING.md) for guidelines.

## License

MIT
