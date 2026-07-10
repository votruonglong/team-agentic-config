---
description: Summarize what changed in this repo since a given point in time, for a standup update.
---

Summarize recent work in this repo for a standup update. Default to commits from the
last 24 hours unless the user specifies otherwise: $ARGUMENTS

Steps:
1. Run `git log --oneline --since="<timeframe>"` (default `24 hours ago`) on the
   current branch.
2. Group commits by theme (feature, fix, chore, refactor) based on their conventional
   commit prefixes.
3. Present a short bullet summary: what changed and why, not a raw commit list.
   Skip merge commits and trivial ones (typo fixes, formatting) unless nothing else
   happened.
