<script lang="ts">
  import Section from "./Section.svelte";

  const steps = [
    {
      title: "Sign in",
      body: "Use your GitHub or Google account, or get a sign-in link by email.",
    },
    {
      title: "Run the setup command",
      body: "Copy it from the setup page. It saves your API key and installs the editor plugins it finds.",
    },
    {
      title: "Start building",
      body: "Open your editor and code. Your time shows up on the dashboard within a few minutes.",
    },
  ];
</script>

<!-- Timeline (ui.aceternity.com) with diamond markers. -->
<Section id="setup" eyebrow="How it works" title="Tracking in three steps">
  <ol class="grid grid-cols-1 gap-4 md:grid-cols-3">
    {#each steps as { title, body }, i}
      <li class="gt-panel p-7">
        <p class="gt-eyebrow mb-4 flex items-center gap-3">
          <span class="gt-diamond"></span>Step {i + 1}
          <span class="h-px flex-1 bg-[var(--gt-line)]"></span>
        </p>
        <h3 class="mb-2 text-lg font-bold text-surface-content">{title}</h3>
        <p class="text-base leading-relaxed text-secondary">{body}</p>
      </li>
    {/each}
  </ol>
</Section>
