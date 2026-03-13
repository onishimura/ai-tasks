#!/bin/bash
# Install ai-tasks into your project
# Usage: ./install.sh /path/to/your/project

set -e

TARGET="${1:-.}"

if [ ! -d "$TARGET" ]; then
  echo "Error: Directory '$TARGET' does not exist."
  exit 1
fi

TASKS_DIR="$TARGET/tasks"

if [ -d "$TASKS_DIR" ]; then
  echo "Error: $TASKS_DIR already exists. Remove it first or install manually."
  exit 1
fi

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Create directory structure
mkdir -p "$TASKS_DIR/logs"
mkdir -p "$TASKS_DIR/notes"
mkdir -p "$TASKS_DIR/plans"
mkdir -p "$TASKS_DIR/specs"

# Copy the spec
cp "$SCRIPT_DIR/tasks/CLAUDE.md" "$TASKS_DIR/CLAUDE.md"

# Copy starter files from templates
cp "$SCRIPT_DIR/tasks/_templates/current.md" "$TASKS_DIR/current.md"
cp "$SCRIPT_DIR/tasks/_templates/backlog.md" "$TASKS_DIR/backlog.md"

# Copy templates for reference
cp "$SCRIPT_DIR/tasks/_templates/log-template.md" "$TASKS_DIR/logs/_template.md"
cp "$SCRIPT_DIR/tasks/_templates/note-template.md" "$TASKS_DIR/notes/_template.md"
cp "$SCRIPT_DIR/tasks/_templates/plan-template.md" "$TASKS_DIR/plans/_template.md"

# Add to .gitignore if it exists and doesn't already have it
if [ -f "$TARGET/.gitignore" ]; then
  if ! grep -q "^/tasks/" "$TARGET/.gitignore" 2>/dev/null; then
    echo "" >> "$TARGET/.gitignore"
    echo "# ai-tasks" >> "$TARGET/.gitignore"
    echo "/tasks/" >> "$TARGET/.gitignore"
    echo "Added /tasks/ to .gitignore"
  fi
else
  echo "Note: No .gitignore found. Consider adding /tasks/ to yours."
fi

echo "Installed ai-tasks to $TASKS_DIR"
echo ""
echo "Next step: Add this to your project's CLAUDE.md:"
echo ""
echo '  ## Task Management'
echo '  Read and follow [`/tasks/CLAUDE.md`](./tasks/CLAUDE.md) for task management workflows.'
echo ''
echo '  Common shorthands:'
echo '  - `status` → Read `tasks/current.md`, summarize active work'
echo '  - `wrap up` → Run the end-of-session routine from `tasks/CLAUDE.md`'
