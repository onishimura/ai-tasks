# Contributing

Thanks for your interest in improving ai-tasks!

## What's in scope

- Bug fixes and clarity improvements to the spec (`tasks/CLAUDE.md`)
- Template improvements (`tasks/_templates/`)
- README and documentation updates
- Installer script fixes (`install.sh`)

## What's out of scope

- Adding external dependencies — the system is intentionally just markdown and a shell script
- Major structural changes to the task format — these break existing users' workflows
- Tool-specific features — the spec should stay tool-agnostic

## How to contribute

1. Fork the repo and create a branch
2. Make your changes
3. Test the installer: `./install.sh /tmp/test-project` and verify the output
4. Open a PR with a short description of what you changed and why

## Style guidelines

- Keep markdown files clean and scannable
- Prefer short, direct language
- If you're changing the spec, consider how it reads from an AI assistant's perspective — it needs to be unambiguous and actionable
- Templates should be minimal — just enough structure to get started, not more

## Questions?

Open an issue. Happy to discuss before you start working on something.
