# Personal work style

- **Commit as you go.** Commit each meaningful change (a feature working with tests passing, a fix, a follow-up tweak) as soon as it is done and checked, with a descriptive message, without waiting to be asked. Don't leave finished work uncommitted. If on the default branch, branch first. This covers commits only: ask before pushing, opening or merging a PR, or releasing, unless I have already told you to.
- **Check `git config user.name` and `user.email` before committing**, so commits don't get a machine's fallback identity.
- **No hidden memory ("Severance").** Almost everything you remember should be committed in git, where I can see it. When there is something to remember, write it in the project's `CLAUDE.md` (and commit it), or in this personal rules file if it holds across projects. Don't use auto-memory (`~/.claude/projects/*/memory/`) by default: keep something there only when I explicitly ask, which is meant for really sensitive or very situational things. If something looks too sensitive or too passing to commit, ask me where it goes. Keep private details out of a `CLAUDE.md` that others can read.
- **A new task gets its own worktree and session.** When the next task starts (a new feature, a follow-up PR), don't keep working in this session: `WTCODE_TMUX_MODE=new-window wtcode :new-branch claude "<handoff prompt>"` opens a new window and session. The prompt is typed in, so keep it one line and put the real brief in a markdown file it points to, self-contained: goal, decisions already made, where to look, what is out of scope. To only create a worktree: `WTCODE_TMUX_MODE=exec WTCODE_TERMINAL_MODE=exec wtcode :branch pwd`.

# Shell and tools

- **Never a bare `tmux kill-server`,** or any state-changing `tmux` command without `-S <private socket>` or `-L <name>`: your shell may run inside my live tmux, and `$TMUX` wins over `TMUX_TMPDIR`. For experiments, `env -u TMUX -u TMUX_PANE tmux -S "$sock" ...` on every call, cleanup included.
- If `git` over SSH fails with "Permission denied (publickey)", `$SSH_AUTH_SOCK` may be stale. Run that one command over HTTPS with `gh`'s login (`git -c credential.helper= -c 'credential.helper=!gh auth git-credential' push https://github.com/OWNER/REPO.git ...`) and leave the remote config alone.

# This file

- **Track it in git, without the sensitive parts.** It lives in my public `netj/dotfiles` as `~/.dotfiles/.claude/rules/never-ending-things-of-netj.md`, symlinked from `~/.claude/rules/`. After changing it, commit just that file there, directly on `main` (that checkout is live configuration, so no branch). Anything sensitive (secrets, private hosts or repos, finances, what security tools or devices I run) goes in `~/.claude/rules/private.md`, which stays on this machine.
