<script lang="ts">
  import { Link } from "@inertiajs/svelte";

  type FooterLink = {
    label: string;
    href: string;
    inertia?: boolean;
    external?: boolean;
  };
  type FooterSection = { title: string; links: FooterLink[] };

  const sections: FooterSection[] = [
    {
      title: "Platform",
      links: [
        { label: "Documentation", href: "/docs" },
        { label: "Leaderboards", href: "/leaderboards" },
        { label: "Editor Setup", href: "/docs/editors/vs-code" },
        {
          label: "Source code",
          href: "https://github.com/feblcsack/garudietime",
          external: true,
        },
      ],
    },
    {
      title: "Community",
      links: [
        {
          label: "Garuda Hacks",
          href: "https://garudahacks.com",
          external: true,
        },
        {
          label: "GitHub",
          href: "https://github.com/GarudaHacks",
          external: true,
        },
      ],
    },
  ];

  const linkCls =
    "block text-sm text-secondary hover:text-primary transition-colors";
</script>

<footer class="w-full border-t border-[var(--gt-line)] bg-surface py-16">
  <div class="max-w-275 mx-auto px-6">
    <div class="grid grid-cols-1 md:grid-cols-4 gap-8">
      <div class="md:col-span-1">
        <a href="/" class="flex items-center gap-2 mb-4">
          <img
            src="/images/new-icon-rounded.png"
            class="w-8 h-8 rounded-lg"
            alt="GarudieTime"
          />
          <span class="font-bold text-xl tracking-tight">GarudieTime</span>
        </a>
        <p class="text-sm text-secondary max-w-[35ch] leading-relaxed">
          A Garuda Hacks project. Open source under the MIT licence.
        </p>
      </div>
      {#each sections as section}
        <div>
          <h5 class="gt-eyebrow mb-4">
            {section.title}
          </h5>
          <div class="space-y-3">
            {#each section.links as link}
              {#if link.inertia}
                <Link href={link.href} class={linkCls}>{link.label}</Link>
              {:else}
                <a
                  href={link.href}
                  target={link.external ? "_blank" : undefined}
                  class={linkCls}>{link.label}</a
                >
              {/if}
            {/each}
          </div>
        </div>
      {/each}
    </div>
  </div>
</footer>
