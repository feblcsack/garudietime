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

<Section id="faq" eyebrow="FAQ" title="Questions hackers ask">
  <div class="mx-auto max-w-3xl space-y-3">
    {#each faqs as { q, a }}
      <details class="gt-panel group">
        <summary
          class="flex cursor-pointer list-none items-center justify-between gap-4 px-6 py-5 font-bold text-surface-content [&::-webkit-details-marker]:hidden"
        >
          {q}
          <Icon
            src={Plus}
            size="20"
            class="shrink-0 text-primary transition-transform group-open:rotate-45"
          />
        </summary>
        <p class="px-6 pb-5 leading-relaxed text-secondary">{a}</p>
      </details>
    {/each}
  </div>
</Section>
