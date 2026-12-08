<script lang="ts">
  import { Icon, ArrowRight } from "svelte-hero-icons";

  interface Props {
    label: string;
    sublabel?: string;
    onclick: () => void;
  }

  let { label, sublabel, onclick }: Props = $props();
</script>

<button
  type="button"
  {onclick}
  class="gt-panel group flex min-h-28 cursor-pointer flex-col items-start justify-between gap-3 p-4 text-left transition-colors hover:border-primary focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary"
>
  <span class="block">
    <span class="block text-base font-semibold text-balance">{label}</span>
    {#if sublabel}
      <span class="mt-2 block text-sm text-balance text-secondary"
        >{sublabel}</span
      >
    {/if}
  </span>
  <Icon src={ArrowRight} size="20" class="self-end text-primary" />
</button>
