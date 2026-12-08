<script lang="ts">
  const links = [
    { label: "Docs", href: "/docs" },
    { label: "Leaderboards", href: "/leaderboards" },
    {
      label: "Source code",
      href: "https://github.com/feblcsack/garudietime",
      external: true,
    },
    {
      label: "Garuda Hacks",
      href: "https://garudahacks.com",
      external: true,
    },
  ];
</script>

<footer class="w-full border-t border-[var(--gt-line)] px-6 py-8">
  <div
    class="mx-auto flex max-w-[960px] flex-wrap items-center justify-between gap-4 text-sm text-secondary"
  >
    <p>GarudieTime by Garuda Hacks, open source under the MIT licence</p>
    <nav class="flex flex-wrap gap-5">
      {#each links as link (link.href)}
        <a
          href={link.href}
          target={link.external ? "_blank" : undefined}
          class="transition-colors hover:text-primary">{link.label}</a
        >
      {/each}
    </nav>
  </div>
</footer>
