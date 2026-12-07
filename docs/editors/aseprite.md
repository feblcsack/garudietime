---
title: Aseprite
sidebar: { icon: "/images/editor-icons/aseprite-32.webp" }
---
![Aseprite](../../public/images/editor-icons/aseprite-128.png)

Let's set up Aseprite to count how much time you spend making art!

## Step 1: Make a GarudieTime account

<a href="/signin" data-astro-reload>Sign in to GarudieTime</a> with GitHub, Google or your email. Your account is created the first time.

## Step 2: Get your settings ready

Click this link to the **<a href="/setup" data-astro-reload>setup page</a>**. It will set up your account so it works with Aseprite.

## Step 3: Add the plugin to Aseprite

We will be using a community plugin to connect Aseprite to GarudieTime. Thanks to the creator: **[espcaa](https://github.com/espcaa)** who created this plugin to work with GarudieTime. Here are the instructions:

1. Go to this GitHub page: **[Wakatime-Aseprite](https://github.com/espcaa/wakatime-aseprite)**
2. Download the latest release from the **releases page**
3. Open Aseprite
4. Open your settings menu (`Ctrl + K` on Windows/Linux or `⌘ + ,` on macOS or **Edit > Preferences**)
5. Go to **Extensions** & add an extension with the file you just downloaded

After installing, you will need to grab your GarudieTime API key and manually add it to your global configuration file:

1. Open your global `.wakatime.cfg` file located in your user home directory.
2. Structure the file with the custom GarudieTime endpoint and your API key (grab your key from <a href="/my/settings/setup" data-astro-reload>Settings → Setup</a>):

   ```ini
   [settings]
   api_url = https://YOUR_GARUDIETIME_HOST/api/hackatime/v1
   api_key = YOUR_API_KEY
   ```

### Naming your projects
To ensure your canvas displays correctly on the GarudieTime dashboard: 
* Go to **Home > ☰ > Set Project Name** 
* You'll need to do this each time you start a project for it to track correctly on GarudieTime.


## If something goes wrong

**Can't see your time?** Go back to the <a href="/setup" data-astro-reload>setup page</a> and try again.

**Plugin not working?** Make sure your `.wakatime.cfg` file has the correct API key and home directory path

**Still having trouble?** Ask a Garuda Hacks mentor.

## What happens next

Start drawing! Your time will show up on your <a href="/" data-astro-reload>GarudieTime page</a> in a few minutes.


**Special thanks to [espcaa](https://github.com/espcaa) for creating the plugin for use with GarudieTime.**
