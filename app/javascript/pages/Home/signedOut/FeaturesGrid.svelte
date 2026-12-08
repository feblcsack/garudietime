<script lang="ts">
  import Section from "./Section.svelte";
  import {
    Icon,
    Clock,
    ChartPie,
    Trophy,
    Flag,
    ArrowDownTray,
    LockClosed,
    type IconSource,
  } from "svelte-hero-icons";

  const features: { title: string; description: string; icon: IconSource }[] = [
    {
      title: "Automatic tracking",
      description:
        "Your editor plugin records time while you work. There is no timer to start or stop",
      icon: Clock,
    },
    {
      title: "Projects and languages",
      description:
        "See where the hours went by project, language, editor and operating system",
      icon: ChartPie,
    },
    {
      title: "Leaderboards",
      description:
        "Connect GitHub to see who built the most today and over the last 7 days",
      icon: Trophy,
    },
    {
      title: "Goals",
      description:
        "Set a daily, weekly or monthly target and follow it on your dashboard",
      icon: Flag,
    },
    {
      title: "Import and export",
      description:
        "Bring your WakaTime history, download your data as JSON or use the API",
      icon: ArrowDownTray,
    },
    {
      title: "Your code stays private",
      description:
        "Only metadata is sent, such as file names, languages and timestamps",
      icon: LockClosed,
    },
  ];
</script>

<Section id="features" title="What you get">
  <ul class="grid gap-x-8 gap-y-8 sm:grid-cols-2 lg:grid-cols-3">
    {#each features as { title, description, icon } (title)}
      <li class="border-t border-[var(--gt-line)] pt-4">
        <Icon src={icon} size="20" class="mb-3 text-primary" />
        <h3 class="font-semibold text-surface-content">{title}</h3>
        <p class="mt-1 text-sm leading-6 text-secondary">{description}</p>
      </li>
    {/each}
  </ul>
</Section>
