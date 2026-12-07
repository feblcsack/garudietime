<script lang="ts">
  import Section from "./Section.svelte";
  import {
    Icon,
    Clock,
    CodeBracketSquare,
    DocumentText,
    ArrowDownTray,
    Trophy,
    LockClosed,
    type IconSource,
  } from "svelte-hero-icons";

  type Feature = {
    title: string;
    description: string;
    icon: IconSource;
    span?: string;
  };

  const features: Feature[] = [
    {
      title: "Automatic time tracking",
      description:
        "Tracking starts when you type and stops when you take a break. There is no timer to remember during the hackathon.",
      icon: Clock,
      span: "md:col-span-2",
    },
    {
      title: "Language stats",
      description:
        "See the stack you actually used, broken down by project and language.",
      icon: CodeBracketSquare,
    },
    {
      title: "File-level insights",
      description: "Drill into the files that took most of your time.",
      icon: DocumentText,
    },
    {
      title: "Leaderboards",
      description:
        "Connect GitHub to see who has been building the most, daily and weekly.",
      icon: Trophy,
    },
    {
      title: "Your data stays yours",
      description: "Export your whole history as JSON or use the API.",
      icon: ArrowDownTray,
    },
    {
      title: "We never see your code",
      description:
        "Your editor only sends metadata such as file names, project names, languages and timestamps.",
      icon: LockClosed,
      span: "md:col-span-3",
    },
  ];

  // Decorative bars for the first card, not real data.
  const bars = [30, 45, 38, 62, 54, 80, 66, 92, 74, 100, 58, 84];
</script>

<!-- Bento grid (ui.aceternity.com). -->
<Section
  id="features"
  eyebrow="Features"
  title="Built for the hackathon weekend"
  description="Everything you need to see where your build time went."
>
  <div class="grid grid-cols-1 gap-4 md:grid-cols-3">
    {#each features as { title, description, icon, span }, i}
      <div class="gt-panel flex flex-col p-7 {span ?? ''}">
        <span
          class="mb-4 flex size-11 items-center justify-center rounded-md border border-[var(--gt-line)] bg-primary/10"
        >
          <Icon src={icon} solid size="22" class="text-primary" />
        </span>
        <h3 class="mb-2 text-lg font-bold text-surface-content">{title}</h3>
        <p class="text-base leading-relaxed text-secondary">{description}</p>
        {#if i === 0}
          <div class="mt-6 flex h-16 items-end gap-1.5" aria-hidden="true">
            {#each bars as height}
              <span
                class="flex-1 rounded-t bg-primary/70"
                style:height={`${height}%`}
              ></span>
            {/each}
          </div>
        {/if}
      </div>
    {/each}
  </div>
</Section>
