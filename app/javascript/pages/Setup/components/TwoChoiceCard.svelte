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
  class="gt-panel group flex min-h-36 cursor-pointer flex-col items-start justify-between gap-4 p-6 text-left transition-transform duration-200 hover:-translate-y-1 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-primary active:translate-y-0 motion-reduce:transition-none motion-reduce:hover:translate-y-0"
>
  <span class="block">
    <span class="block text-xl font-extrabold text-balance">{label}</span>
    {#if sublabel}
      <span class="mt-2 block text-sm text-balance text-secondary"
        >{sublabel}</span
      >
    {/if}
  </span>
  <Icon
    src={ArrowRight}
    size="20"
    class="self-end text-primary transition-transform group-hover:translate-x-1"
  />
</button>
