# vimrepo

My Vim setup: the vimrc, the plugin list and a few colorschemes, plus a script that puts them in place on a new machine.

## New machine

```sh
git clone https://github.com/gaieepo/vimrepo.git
./vimrepo/install.sh
```

Needs `git` and Vim 8 or newer. The script:

1. symlinks the tracked files into `$HOME` (table below),
2. clones Vundle and the catppuccin and gruvbox colorschemes,
3. runs `:PluginInstall` for everything listed in `plugins.vim`.

Anything it would replace is moved to `<name>.bak.<timestamp>` first, and it is safe to re-run.

## Keeping machines in sync

The files in `$HOME` are symlinks into this clone, so editing `~/.vimrc` edits the repo. Commit and push from here, then `git pull` on the other machines. After pulling a change to `plugins.vim`, run `:PluginInstall` in Vim.

The links point at wherever the clone lives. If you move it, re-run `install.sh`.

## What is tracked

| In this repo              | Linked at                         |
| ------------------------- | --------------------------------- |
| `vimrc`                   | `~/.vimrc`                        |
| `plugins.vim`             | `~/.vim/plugins.vim`              |
| `colors/`                 | `~/.vim/colors`                   |
| `google_python_style.vim` | `~/.vim/google_python_style.vim`  |

The plugins themselves (`~/.vim/bundle`, `~/.vim/pack`) are not tracked; each machine downloads them. To track another file, add it here and give it a `link` line in `install.sh`.

## Per-machine differences

Two optional files, read if they exist and never tracked:

- `~/.vim/local.vim` is sourced at the end of the vimrc, for settings that belong to one machine.
- `~/.vim/plugins.local.vim` is sourced inside the Vundle block, for extra `Plugin '...'` lines.

For differences worth tracking, branch in the vimrc itself with `if has('mac')` / `if has('linux')`.

## Optional tools

- Vim built with `+python3`, for UltiSnips (`install.sh` warns if it is missing).
- `ruff` for Python linting and formatting through ALE; `rustfmt` for Rust.
