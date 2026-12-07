---
title: Projects and GitHub
---

GarudieTime creates projects from the project name sent by your editor plugin. By default, WakaTime-compatible plugins usually detect that name from version control or your editor workspace.

## Set a stable project name

Create a `.wakatime-project` file in the project root when automatic detection chooses the wrong name. Put the desired project name on the first line:

```text title=".wakatime-project"
my-hackathon-project
```

An empty file uses the folder name. An optional second line overrides the branch name. This file is different from a `.wakatime` file, which contains project-specific plugin settings.

Choose the name before accumulating substantial activity. GarudieTime treats each distinct name as a separate project.

## Connect GitHub

Open <a href="/my/projects" data-astro-reload>Projects</a> and select **Sign in with GitHub**. GarudieTime scans repositories available to your GitHub account and organisations, then matches unmapped projects by name.

Automatic matching links the repository to the coding project; it does not import GitHub activity or change your recorded coding time.

To correct a match:

1. Open <a href="/my/projects" data-astro-reload>Projects</a>.
2. Select the edit action beside the project.
3. Enter a GitHub repository URL that your connected account can access.

GarudieTime currently supports GitHub repository links only. Private repositories remain subject to GitHub access checks.

## Share or archive a project

Sharing creates a link-visible project statistics page. Anyone with that link may see the project statistics, so review the project name and data before enabling it.

Archiving removes a project from normal project lists and most statistics without deleting its heartbeats. You can switch to archived projects and restore it later.
