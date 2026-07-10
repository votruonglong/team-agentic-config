# team-agentic-config

Shared Claude Code configuration for the team — skills, subagents, slash commands, and
baseline conventions that every project should start with. Kept in one repo so updates
propagate to all projects instead of being copy-pasted and drifting out of sync.

## What's in here

```
team-agentic-config/
├── CLAUDE.md          # baseline team conventions, imported into each project's CLAUDE.md
├── settings.example.json  # example shared permissions/hooks — copy what you need, don't blind-apply
├── scripts/
│   └── sync.sh          # copies skills/agents/commands into the project's .claude/ tree
├── skills/
│   ├── research/          # research a topic/repo/library before deciding or acting
│   ├── debugging/         # find root cause before fixing, don't guess-patch symptoms
│   ├── pr-description/    # write a PR summary + test plan from the actual diff
│   └── security-review/   # lightweight pre-merge check for common vulnerability classes
├── agents/
│   ├── code-reviewer.md   # proactive diff review for correctness/security/reuse
│   ├── debugger.md        # delegates to skills/debugging, report-only constraint
│   ├── test-writer.md     # writes tests matching the project's existing conventions
│   └── security-reviewer.md  # delegates to skills/security-review, report-only constraint
└── commands/
    └── standup.md         # summarize recent commits for a standup update
```

## Using this in a new project

**Don't submodule this repo directly at `.claude/`.** Claude Code only auto-discovers
skills/agents/commands at the exact paths `.claude/skills/`, `.claude/agents/`,
`.claude/commands/` — if the whole `.claude/` folder is a submodule (a separate nested
git repo), there's no clean place left for the project's *own* skills/agents or for
`.claude/settings.local.json` (which Claude Code writes itself for locally-approved
permissions). Files landing inside a submodule's working tree are untracked from the
outer project's point of view — easy to accidentally commit into the shared repo, or
lose entirely if someone runs a clean/reset inside that directory.

Instead, mount it at a neutral subpath and sync from there:

```bash
git submodule add https://github.com/<org>/team-agentic-config.git .claude/shared
bash .claude/shared/scripts/sync.sh
```

This copies `skills/`, `agents/`, `commands/` from `.claude/shared/` into the
project's own `.claude/skills/`, `.claude/agents/`, `.claude/commands/`. Those copies
are regular, project-owned files — commit them normally. `.claude/` itself stays a
plain directory, so the project can freely add its own skills/agents next to the
synced ones, and `.claude/settings.local.json` stays project-only (gitignore it as
usual — it never touches this repo).

The generated copies are just that — generated. Don't hand-edit them; edit the
source under `.claude/shared/` and re-run `sync.sh`.

### Pulling in the baseline CLAUDE.md

In the project's own root `CLAUDE.md`, import the shared conventions with:

```
@.claude/shared/CLAUDE.md
```

Project-specific rules go below the import and can override/extend it — Claude reads
both.

### Cloning a project that already has this submodule

```bash
git clone --recurse-submodules <project-url>
# or, if already cloned:
git submodule update --init --recursive
bash .claude/shared/scripts/sync.sh
```

### Updating to a newer version of the shared config

```bash
cd .claude/shared
git pull origin main
cd ../..
bash .claude/shared/scripts/sync.sh
git add .claude
git commit -m "chore: update shared agentic config"
```

This pins each project to a specific commit of this repo on purpose — a project won't
silently pick up a breaking change to a shared skill until someone deliberately bumps
the submodule pointer and re-runs the sync.

## Contributing

Changes here affect every project that uses this submodule. Go through a PR:
propose the change, get it reviewed, merge, then bump the submodule pointer + re-sync
in whichever project needs it first, verify nothing broke, then roll out to the rest.

Don't put project-specific or secret-bearing content in this repo — it's meant to be
generic across projects.
