---
title: Terminal
sidebar: { icon: "/images/editor-icons/terminal-32.webp" }
---
![Terminal](../../public/images/editor-icons/terminal-128.png)

Follow these steps to start tracking your coding time in Terminal with GarudieTime.

## Step 1: Sign in to GarudieTime

Make sure you have a <a href="/signin" data-astro-reload>GarudieTime account</a> and are signed in.

## Step 2: Run the setup script

Visit the <a href="/setup" data-astro-reload>setup page</a> to automatically configure your API key and endpoint. This ensures everything works perfectly with GarudieTime.

## Step 3: Install Terminal plugin

Run this command in your terminal to install the terminal-wakatime plugin:

```bash
curl -fsSL https://raw.githubusercontent.com/hackclub/terminal-wakatime/main/install.sh | bash
```

This installs `terminal-wakatime` and automatically configures it for bash, zsh, or fish shells. The plugin will use your GarudieTime configuration from the setup script.

## Troubleshooting

- **Not seeing your time?** Make sure you completed the <a href="/setup" data-astro-reload>setup page</a> first
- **Plugin not working?** Try restarting Terminal after installation
- **Still stuck?** Ask a Garuda Hacks mentor.

## Next steps

Once configured, your coding time will automatically appear on your <a href="/" data-astro-reload>GarudieTime dashboard</a>. Happy coding!
