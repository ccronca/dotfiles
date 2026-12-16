# Cheatsheet

Learn a few at a time. Run `cheat` for everything, `cheat vim` for one area, `tip` for a random one.
Only lines starting with `- [area]` are read by those commands.

Areas: gnome, fzf, shell, git, tmux, vim, opencode, oc

Refresh the list of what I use most:

```bash
sed 's/^: [0-9]*:[0-9]*;//' ~/.zsh_history | awk '{print $1}' | sort | uniq -c | sort -rn | head -20
```

## GNOME

- [gnome] `Super` — Activities overview; just start typing to search apps
- [gnome] `Alt+Tab` — switch between windows (my setting)
- [gnome] `Super+Tab` — switch between apps (my setting)
- [gnome] ``Super+` `` — switch between windows of the same app
- [gnome] `Super+Left/Right` — tile window to half the screen
- [gnome] `Super+Up/Down` — maximize / restore window
- [gnome] `Super+Shift+Left/Right` — move window to another monitor
- [gnome] `Ctrl+Alt+Up/Down` — switch workspace
- [gnome] `Ctrl+Alt+Shift+Up/Down` — move window to another workspace
- [gnome] `Super+V` — notifications and calendar
- [gnome] `Super+L` — lock screen
- [gnome] `Print` — screenshot tool (also does screen recording)
- [gnome] `Alt+F2` — run a command

## fzf

- [fzf] `Ctrl+R` — fuzzy search command history
- [fzf] `Ctrl+T` — fuzzy find a file and paste its path at the cursor
- [fzf] `Alt+C` — fuzzy find a directory and cd into it
- [fzf] `'text` — exact match instead of fuzzy
- [fzf] `^text` / `text$` — match at start / end
- [fzf] `!text` — exclude matches
- [fzf] `a b` — AND (space); `a | b` — OR
- [fzf] `Ctrl+J / Ctrl+K` — move down / up in the list (arrows work too)

## Shell (zsh)

- [shell] `Ctrl+A / Ctrl+E` — jump to start / end of line
- [shell] `Alt+B / Alt+F` — move one word back / forward
- [shell] `Ctrl+W` — delete the word before the cursor
- [shell] `Ctrl+U / Ctrl+K` — delete to start / end of line
- [shell] `Ctrl+Y` — paste what you just deleted
- [shell] `Ctrl+L` — clear the screen
- [shell] `Ctrl+C` — cancel the current command
- [shell] `→` or `End` — accept the grey autosuggestion
- [shell] `Alt+F` — accept one word of the autosuggestion
- [shell] `!!` — repeat last command (`sudo !!` to retry it as root)
- [shell] `!$` or `Alt+.` — last argument of the previous command
- [shell] `Esc Esc` — put `sudo` in front of the current command (sudo plugin)
- [shell] `z name` — jump to a directory you visited before (z plugin)
- [shell] `mcd dir` — mkdir and cd into it (my function)
- [shell] `cat file` — colored, with line numbers (bat)
- [shell] `bat -pp file` — plain colors, no line numbers
- [shell] `bat -l yaml file` — force the syntax language
- [shell] `man cmd` — colored man pages (bat as MANPAGER)

## Git

- [git] `gst` — git status
- [git] `gco` — git checkout
- [git] `gd` — git diff
- [git] `gaa` — git add --all
- [git] `gcmsg "msg"` — git commit -m
- [git] `gp` — git push (first push of a branch just works now)
- [git] `git switch -` — go back to the previous branch
- [git] `git worktree add .worktrees/<name> -b <name>` — new worktree for a task

## tmux (prefix is Ctrl+A)

- [tmux] `Ctrl+A |` — split side by side
- [tmux] `Ctrl+A -` — split top and bottom
- [tmux] `Ctrl+A h/j/k/l` — move between panes
- [tmux] `Ctrl+A c` — new window in the current directory
- [tmux] `Ctrl+A ,` — rename window
- [tmux] `Ctrl+A Space` — jump to the last window
- [tmux] `Ctrl+A Ctrl+H / Ctrl+L` — previous / next window
- [tmux] `Ctrl+A < / >` — move window left / right
- [tmux] `Ctrl+A z` — zoom a pane to full screen and back
- [tmux] `Ctrl+A [` — copy mode (vi keys: `/` search, `v` select, `y` copy)
- [tmux] `Ctrl+A d` — detach (session keeps running; `tmux a` to come back)
- [tmux] `Ctrl+A x` — close pane
- [tmux] `Ctrl+A r` — reload tmux.conf

## Vim (leader is `,`)

- [vim] `Ctrl+P` — fuzzy find files (CtrlP)
- [vim] `,.` — fuzzy find a tag/symbol (CtrlP tags)
- [vim] `,b` or `F8` — toggle the Tagbar outline
- [vim] `F5` — rebuild ctags
- [vim] `Ctrl+H/J/K/L` — move between splits
- [vim] `ciw` — change the word under the cursor
- [vim] `ci"` — change the text inside quotes
- [vim] `dap` — delete a paragraph
- [vim] `.` — repeat the last change
- [vim] `*` — search for the word under the cursor
- [vim] `%` — jump to the matching bracket
- [vim] `Ctrl+O / Ctrl+I` — jump back / forward through cursor history
- [vim] `Ctrl+^` — switch to the previous file
- [vim] `gd` — go to local definition
- [vim] `Ctrl+V` — block (column) select
- [vim] `qa ... q` then `@a` — record and replay a macro
- [vim] `:%s/old/new/gc` — replace everywhere, asking each time
- [vim] `zz` — center the screen on the cursor

## OpenCode (defaults, leader is Ctrl+X; run `/help` if a key differs)

- [opencode] `Ctrl+P` — command palette
- [opencode] `Tab` — switch agent (plan / build)
- [opencode] `Ctrl+X n` — new session
- [opencode] `Ctrl+X l` — list sessions
- [opencode] `Ctrl+X m` — pick a model
- [opencode] `Ctrl+X e` — write the prompt in $EDITOR
- [opencode] `Ctrl+X u / r` — undo / redo last message changes
- [opencode] `Ctrl+X c` — compact the session
- [opencode] `Esc` — interrupt the agent
- [opencode] `@file` — attach a file to the prompt
- [opencode] `!cmd` — run a shell command from the prompt
- [opencode] `/` — slash commands

## oc (my most used command)

- [oc] `oc logs -f --tail=100 <pod>` — follow only the recent logs
- [oc] `oc logs <pod> --since=10m` — logs from the last 10 minutes
- [oc] `oc logs <pod> -p` — logs of the previous (crashed) container
- [oc] `oc logs <pod> -c <container>` — pick a container
- [oc] `oc logs deploy/<name>` — logs without looking up the pod name
- [oc] `oc get pods -w` — watch for changes
- [oc] `oc get pods -o wide` — show node and IP
- [oc] `oc get events --sort-by=.lastTimestamp` — what just happened
- [oc] `oc describe pod <pod>` — see why it is not starting
- [oc] `oc exec -it <pod> -- sh` — shell inside a pod
- [oc] `oc port-forward <pod> 8080:8080` — reach a pod locally
- [oc] `podwhy <pod> -n <ns>` — why a pod is in error (my function)
