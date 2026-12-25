# Atelier

Real terminals that you arrange freely, in one native app. Each one knows about the
[Claude Code](https://claude.com/claude-code) session running in it: what Claude is doing, what was said, which
agents it started and which files it changed. Workspaces keep the folders you work on together. Current version: **0.5.0**.

<!-- Written by each release of Atelier, from packaging/tap/Atelier.md.in in its repository. -->

## Install

With [Homebrew](https://brew.sh), on a Mac (Apple or Intel) or on Linux (x86_64):

```sh
brew install josemartins-ptc/tap/atelier
```

Without Homebrew, on the same computers. On Linux it needs glibc 2.35 or newer, as in Ubuntu 22.04:

```sh
curl -fsSL https://raw.githubusercontent.com/Josemartins-ptc/homebrew-tap/main/install-atelier.sh | sh
```

This checks the download and puts `atelier` and `atelier-hook` in `~/.local/bin`; keep the two together.

> The Linux version is new: it is built and tested automatically, but has had little use on a real desktop.

## First start

```sh
atelier      # ~/.local/bin/atelier, if your shell does not find it
```

1. The first start adds Atelier to your applications: `Atelier.app` in the `Applications` folder of your home
   folder, or an entry in the applications menu on Linux. From then on, open it from there. On a Mac,
   notifications work only when it is opened that way.
2. Open **Settings** and press **Connect** under **Claude Code**. This adds hooks and a status line to
   Claude Code's `settings.json`, after making a backup. Your other hooks stay as they are, and a status line
   of your own still shows. The status line is what tells each terminal's bar how much of Claude's context
   is used.
3. Start Claude in an Atelier terminal. Sessions that were already open have to be started again.

## Update

```sh
brew upgrade josemartins-ptc/tap/atelier
```

Without Homebrew, run the `curl` line above again.

Then quit Atelier and open it again. Atelier asks GitHub once a day for the newest version, and tells you when
there is one. You can turn this off in Settings.

When **Settings** says "Needs an update" under **Claude Code** after an update, press **Update**: a new version
may add something to Claude Code's settings, as 0.5.0 does with the status line.

## Uninstall

1. In **Settings**, press **Disconnect** under **Claude Code**.
2. Quit Atelier, then:

```sh
brew uninstall josemartins-ptc/tap/atelier
```

Without Homebrew:

```sh
rm ~/.local/bin/atelier ~/.local/bin/atelier-hook ~/.local/bin/.atelier-installed
```

3. Move `Atelier.app` to the Trash. On Linux, delete `~/.local/share/applications/atelier.desktop`.

Your notes and history stay in `~/Library/Application Support/Atelier`, or `~/.local/share/atelier` on Linux.
Delete that folder to remove them too.
