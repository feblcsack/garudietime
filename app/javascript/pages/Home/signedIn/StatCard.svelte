<script lang="ts">
  import { fly } from "svelte/transition";
  import { prefersReducedMotion } from "svelte/motion";
  import RollingNumber from "../../../components/motion/RollingNumber.svelte";
  import { reveal } from "../../../components/motion/reveal";

  let {
    label,
    value,
    highlight = false,
    subtitle = "",
    index = 0,
  }: {
    label: string;
    value: string | number;
    highlight?: boolean;
    subtitle?: string;
    index?: number;
  } = $props();

  const text = $derived(String(value || "—"));
  const numeric = $derived(/\d/.test(text));
</script>

<div
  use:reveal={index * 60}
  class="gt-panel motion-lift flex h-full min-w-0 flex-col justify-center {highlight
    ? 'gt-panel-accent col-span-2 p-6 md:row-span-2'
    : 'p-4'}"
>
  <div class="gt-eyebrow mb-2">{label}</div>
  <div
    class="wrap-break-word font-extrabold tracking-tight text-surface-content {highlight
      ? 'text-3xl sm:text-4xl'
      : text.length > 9
        ? 'text-base'
        : 'text-xl'}"
  >
    {#if numeric}
      <RollingNumber value={text} delay={index * 60 + 120} />
    {:else}
      {#key text}
        <span
          class="inline-block"
          in:fly|global={{
            y: 10,
            duration: prefersReducedMotion.current ? 0 : 260,
            delay: prefersReducedMotion.current ? 0 : index * 60 + 120,
          }}>{text}</span
        >
      {/key}
    {/if}
  </div>
  {#if subtitle}
    <span class="mt-1 text-sm text-muted">{subtitle}</span>
  {/if}
</div>
