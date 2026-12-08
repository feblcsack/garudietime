<script lang="ts">
  import { Link } from "@inertiajs/svelte";
  import { staticPages } from "../api";

  type NavLink = {
    href: string;
    label: string;
    external?: boolean;
  };

  let {
    navLinks,
    ctaLabel,
  }: {
    navLinks: NavLink[];
    ctaLabel: string;
  } = $props();
</script>

<header class="fixed top-0 z-50 w-full px-3 pt-3">
  <div
    class="mx-auto flex max-w-[760px] items-center justify-between gap-4 rounded-xl border border-[var(--gt-line)] bg-surface/90 py-2 pr-2 pl-3 backdrop-blur-md"
  >
    <Link href={staticPages.index.path()} class="flex items-center gap-2">
      <img src="/images/new-icon-rounded.png" class="size-7" alt="" />
      <span class="font-semibold">GarudieTime</span>
    </Link>
    <nav class="flex items-center gap-6 text-sm text-secondary">
      {#each navLinks as { href, label, external } (href)}
        <a
          {href}
          target={external ? "_blank" : undefined}
          class="hidden transition-colors hover:text-primary md:inline"
          >{label}</a
        >
      {/each}
      <Link
        href={staticPages.signin.path()}
        class="rounded-lg bg-primary px-3.5 py-1.5 font-semibold text-on-primary"
      >
        {ctaLabel}
      </Link>
    </nav>
  </div>
</header>
