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

<!-- Floating navbar (ui.aceternity.com), framed like garudahacks.com. -->
<header class="fixed top-0 z-50 w-full px-3 pt-3">
  <div
    class="mx-auto flex max-w-[1100px] items-center justify-between gap-4 rounded-lg border border-[var(--gt-line)] bg-surface/85 px-4 py-2.5 shadow-lg shadow-primary/10 backdrop-blur-md"
  >
    <Link href={staticPages.index.path()} class="flex items-center gap-3">
      <img
        src="/images/new-icon-rounded.png"
        class="h-9 w-9 rounded-lg"
        alt=""
      />
      <span class="leading-tight">
        <span class="block text-lg font-extrabold tracking-tight"
          >GarudieTime</span
        >
        <span class="block text-[0.6875rem] text-secondary"
          >by Garuda Hacks</span
        >
      </span>
    </Link>
    <nav class="flex items-center gap-7 text-sm font-medium text-secondary">
      {#each navLinks as { href, label, external }}
        <a
          {href}
          target={external ? "_blank" : undefined}
          class="hidden transition-colors hover:text-primary md:inline"
          >{label}</a
        >
      {/each}
      <Link
        href={staticPages.signin.path()}
        class="rounded-md bg-primary px-4 py-2 font-semibold text-on-primary"
      >
        {ctaLabel}
      </Link>
    </nav>
  </div>
</header>
