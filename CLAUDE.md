# Team baseline conventions

Imported by each project's root CLAUDE.md via `@.claude/shared/CLAUDE.md`. Keep this file
generic — anything specific to one project belongs in that project's own CLAUDE.md,
below the import line, where it can override these defaults.

## Code

- Write code, comments, identifiers, commit messages, and docs in English regardless
  of what language the conversation happens in.
- Follow conventional commits (`feat:`, `fix:`, `chore:`, `refactor:`, ...); the message
  body explains *why*, not what — the diff already shows what changed.
- Prefer editing existing files and reusing existing patterns/utilities over
  introducing new ones. Don't add abstractions, error handling, or config for cases
  that can't happen — match the scope of the change to what was asked.
- No comments that restate what the code obviously does; only comment on non-obvious
  *why* (a workaround, a hidden constraint, a subtle invariant).

## Git

- Never `--force push` to shared branches, never amend a published commit, never skip
  hooks (`--no-verify`) unless explicitly told to.
- Check `git status`/diff before any operation that can discard work
  (`reset --hard`, `checkout .`, `clean -f`).
- Only commit when asked; don't commit proactively mid-task.

## Before calling something done

- Run the project's lint/build/test scripts before reporting a change complete.
- For UI changes, actually exercise the change in the app — a passing type-check is
  not the same as a working feature.

## Working with the user

- Confirm before hard-to-reverse or shared-impact actions: deleting files/branches,
  pushing, installing/removing dependencies, changing CI/CD, touching shared
  infrastructure.
- If you hit unfamiliar repo state (stray files, unknown branches), investigate before
  overwriting or deleting it — it may be someone's in-progress work.
