<script lang="ts">
  import Section from "./Section.svelte";
  import { Icon, Plus } from "svelte-hero-icons";

  const faqs = [
    {
      q: "Is this really free?",
      a: "Yes. GarudieTime is free for Garuda Hacks participants.",
    },
    {
      q: "I already use WakaTime. Can I switch?",
      a: "Yes. The setup command points your existing plugin at GarudieTime and keeps a backup of your old config file. You can also import your WakaTime data.",
    },
    {
      q: "Is my code private?",
      a: "GarudieTime only receives metadata such as file names, project names, timestamps and languages. We never see your source code.",
    },
    {
      q: "Can I read the source code?",
      a: "Yes. GarudieTime is open source under the MIT licence, so you can inspect it or run your own copy.",
    },
  ];
</script>

<Section id="faq" title="Questions">
  <div class="border-b border-[var(--gt-line)]">
    {#each faqs as { q, a }}
      <details class="group border-t border-[var(--gt-line)]">
        <summary
          class="flex cursor-pointer list-none items-center justify-between gap-4 py-4 font-medium text-surface-content [&::-webkit-details-marker]:hidden"
        >
          {q}
          <Icon
            src={Plus}
            size="18"
            class="shrink-0 text-primary transition-transform group-open:rotate-45"
          />
        </summary>
        <p class="max-w-2xl pb-4 text-sm leading-6 text-secondary">{a}</p>
      </details>
    {/each}
  </div>
</Section>
