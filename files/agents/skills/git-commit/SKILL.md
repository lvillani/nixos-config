---
name: git-commit
description: Write a git commit message in the repo's own style. Read before any commit, amend, or message rewrite.
---

# Make the commit

1. Read the change. Run `git status` and `git diff`. Done when you can name every
   changed file and the reason for its change.
2. Find the repo's style. Run `git log -n 25 --pretty=format:%s` and read the subjects.
   Done when you can state the prefix, the casing, the usual subject length, and whether
   the repo writes bodies.
3. Pick the format. When the subjects follow `<type>[scope][!]: <subject>`, use
   [Conventional Commits](#conventional-commits) below. When they do not, copy the style
   you found.
4. Stage. With file paths or globs from the user, stage only those files. Without them,
   stage every changed file. Done when `git diff --cached --stat` lists exactly the
   files this commit must hold.
5. Ask before you commit when a staged change is unclear, or when the staged changes
   serve more than one purpose. The user's words guide the message. The user's paths
   limit the stage.
6. Write the subject on one line, at any length. Use lowercase after the prefix. End it
   without a period. Match the length and the punctuation of the repo's subjects.
7. Add a body only when the subject cannot carry the reason. Wrap the body at 72
   characters. State what changed and why. Add no trailers, such as `Signed-off-by`,
   unless the repo already uses them.
8. Commit with `git commit -m "<subject>" -m "<body>"`.
9. Check the commit. Run `git log -1 --stat`. Done when the subject is one line and the
   file list matches the files you staged.
10. Stop after the commit. Push only when the user asks for a push in the same task.
    Done when `git log -1` shows the new commit.

# Conventional Commits

```
<type>[optional scope][optional !]: <description>

[optional body]

[optional footer(s)]
```

Full specification: https://www.conventionalcommits.org/en/v1.0.0/

## Types

| Type       | Use                                                   |
| ---------- | ----------------------------------------------------- |
| `feat`     | Add a new feature.                                    |
| `fix`      | Fix a bug.                                            |
| `docs`     | Change documentation only.                            |
| `style`    | Change formatting only. No logic changes.             |
| `refactor` | Change code without fixing a bug or adding a feature. |
| `perf`     | Make things faster or use fewer resources.            |
| `test`     | Add or update tests.                                  |
| `build`    | Change the build system or outside dependencies.      |
| `ci`       | Change CI setup or scripts.                           |
| `chore`    | Do maintenance that no other type covers.             |
| `revert`   | Undo a previous commit.                               |

## Scope

The scope is optional. It is a short word in parentheses that names the part of the code
you changed. Prefer a scope the repo already uses.

## Breaking changes

Add `!` after the type or the scope. Add a `BREAKING CHANGE:` footer when the detail
does not fit in the subject.
