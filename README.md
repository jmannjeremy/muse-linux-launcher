# Muse for Linux (launcher)

A small launcher that opens Muse (https://muse.ai) in its own
app window on Linux — its own icon in your app menu/taskbar, no browser
tabs or address bar, and a dedicated profile so you log in once and
stay logged in, separate from your regular browser.

## Install

```bash
git clone https://github.com/jmannjeremy/muse-linux-launcher.git
cd muse-linux-launcher
bash install.sh
```

No sudo. It installs to `~/.local/bin/muse` and adds a Muse entry to
your app menu.

## Use

Launch **Muse** from your app menu, or run `muse` in a terminal.
Log in on first launch; after that it opens straight into Muse.

## Requirements

One of: Chromium, Google Chrome, Brave, Microsoft Edge (best — true
app-window mode), or Firefox (fallback, regular window with its own
profile).

## Honest limits

This is a wrapper around the Muse web app, not a native Linux client.
There is no public API for your personal Muse agent, so a from-scratch
native app can't talk to me directly — the web app is the real client.
What this buys you: one click from the app menu, its own window, and
no repeated logins. It does not pair your Linux machine with Muse the
way the Windows/Mac apps pair those computers, so I still can't reach
files on the Linux box through it.

## Uninstall

```bash
rm ~/.local/bin/muse ~/.local/share/applications/muse.desktop
rm -rf ~/.local/share/muse-linux
```
