---
title: Install an editor plugin
---

Here's how to connect your code editor to GarudieTime.

## What you need

- A code editor, such as VS Code, PyCharm or Vim
- A <a href="/signin" data-astro-reload>GarudieTime account</a>

## Step 1: Run garudietime-setup

Open the <a href="/setup" data-astro-reload>setup page</a>, choose **Terminal (automatic)** and run the command it shows. [garudietime-setup](https://github.com/feblcsack/garudietime-setup) writes your API key and this server's address to `~/.wakatime.cfg` and installs the plugin for the editors it finds. It backs up any existing config first.

## Step 2: Add a plugin for any other editor

If your editor was not set up automatically, install its WakaTime plugin. The [editor guides](/docs#editor-guides) cover each one.

## Already have a WakaTime plugin?

Run the command from the <a href="/setup" data-astro-reload>setup page</a>. Your plugin keeps working and starts sending to GarudieTime. Your previous config is saved to `~/.wakatime.cfg.backup-<time>`.

## Check that it works

Restart your editor and code for a few minutes. Your time shows up on your <a href="/" data-astro-reload>dashboard</a>.

## Need help?

- **Not seeing your time?** Check that `api_url` in `~/.wakatime.cfg` matches the one in <a href="/my/settings/setup" data-astro-reload>Settings → Setup</a>
- **Plugin not working?** Close your editor and open it again
- **Still stuck?** Ask a Garuda Hacks mentor
