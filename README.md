# My dot files


## Claude Code

Global config in `claude/`, installed into `~/.claude` (all projects, Linux and macOS):
* `CLAUDE.md`: global rules loaded at the start of every session.
* `statusline.sh`: two line status bar at the bottom of the session.
* `settings.json`: keys merged into `~/.claude/settings.json` (registers the status line).

### To configure Claude Code:
* Install `jq` (`sudo apt install jq` or `brew install jq`).
* `./claude/install.sh`

Symlinks `CLAUDE.md` and `statusline.sh`, merges `settings.json`. Safe to re-run;
anything it replaces is kept as `<name>.bak.<timestamp>`.

Verify with `/context` in a session — `CLAUDE.md` should appear under **Memory files**.

### Status line
Wide terminal (about 120+ columns): one line, context left, usage right.
```
Opus 5.5 · dotfiles ⎇ master* · ctx ███████░░░ 68% 136k/200k      5h ████│░░░░░ 41% ↻18:40   7d ██░░│░░░░░ 22% ↻Thu 09:00
```
Narrow terminal: two lines.
```
Opus 5.5 · dotfiles ⎇ master* · ctx ███████░░░ 68% 136k/200k
5h ████│░░░░░ 41% ↻18:40   7d ██░░│░░░░░ 22% ↻Thu 09:00
```
* `ctx`: context window used, tokens used / window size.
* `5h`: current session limit, `7d`: weekly limit. Same numbers as `/usage`.
  Pro/Max plans only, shown after the first reply of a session. `↻` is reset time.
* `│`: even pacing. Fill past it means you burn the limit faster than it resets.
* Colors: green under 60%, yellow under 80%, red from 80%.

## Vim

Config in `vim/`, no plugins. Syntax highlighting, line numbers, `retrobox` colorscheme
(`habamax` on vim 9.0, `desert` on older).

### To configure vim:
* `./vim/setup.sh`

Symlinks `~/.vim` to `vim/`; vim reads `~/.vim/vimrc`. Safe to re-run; an existing
`~/.vim` or `~/.vimrc` is kept as `<name>.bak.<timestamp>`.
