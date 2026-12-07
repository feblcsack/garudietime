---
title: Figma
sidebar: { icon: "/images/editor-icons/figma-32.webp" }
---
![Figma](../../public/images/editor-icons/figma-128.png)

Follow these steps to start tracking your design work in Figma with GarudieTime.

## Step 1: Sign in to GarudieTime

Make sure you have a <a href="/signin" data-astro-reload>GarudieTime account</a> and are signed in.

## Step 2: Install the extension

Visit the [GitHub page](https://github.com/SkyfallWasTaken/figma-wakatime) and install the extension on Chrome or Firefox.

## Step 3: Configure API credentials

1. Click the "puzzle piece" icon on your toolbar
2. Click on "WakaTime for Figma"
3. For the API key, use your GarudieTime API key (which is located <a href="/my/settings/setup" data-astro-reload>here</a>)
4. For the API URL, use `https://YOUR_GARUDIETIME_HOST/api/hackatime/v1`

## Troubleshooting

- **Plugin not working?** Try refreshing your Figma after installation. You should see a "WakaTime for Figma is running!" toast when you open a Figma design.
- **Using FigJam or Figma Slides?** The plugin currently doesn't support FigJam or Figma Slides - it only works for the main editor. If you would like support for this, open an issue on the extension's [GitHub page.](https://github.com/SkyfallWasTaken/figma-wakatime)
- **Is time being misattributed to different projects?** The extension uses your Figma filename as the GarudieTime project name. So make sure it's not called "Untitled" or something similar!
- **Still stuck?** Ask a Garuda Hacks mentor.

Once configured, your activity time will automatically appear on your <a href="/" data-astro-reload>GarudieTime dashboard</a>. Happy designing!
