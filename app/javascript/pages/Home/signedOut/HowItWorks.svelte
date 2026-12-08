<script lang="ts">
  import Section from "./Section.svelte";

  const steps = [
    {
      title: "Sign in",
      body: "Use GitHub, Google or a sign-in link sent to your email",
    },
    {
      title: "Connect your editor",
      body: "Run the one-line command from the setup page, then restart the editor",
    },
    {
      title: "Build",
      body: "Time appears on your dashboard a few minutes after you start typing",
    },
  ];
</script>

<Section id="setup" title="Set up in three steps">
  <ol class="grid gap-3 md:grid-cols-3">
    {#each steps as { title, body }, i (title)}
      <li class="gt-panel p-5">
        <span class="gt-label tabular-nums">{i + 1}</span>
        <h3 class="mt-2 font-semibold text-surface-content">{title}</h3>
        <p class="mt-1 text-sm leading-6 text-secondary">{body}</p>
      </li>
    {/each}
  </ol>
</Section>
