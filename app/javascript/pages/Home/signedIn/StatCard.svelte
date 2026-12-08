<script lang="ts">
  import RollingNumber from "../../../components/motion/RollingNumber.svelte";

  let {
    label,
    value,
    highlight = false,
  }: {
    label: string;
    value: string | number;
    highlight?: boolean;
  } = $props();

  const text = $derived(String(value || "—"));
</script>

<div
  class="gt-panel flex h-full min-w-0 flex-col justify-between gap-1 px-4 py-3 {highlight
    ? 'gt-panel-accent'
    : ''}"
>
  <div class="gt-label">{label}</div>
  <div
    class="truncate text-lg font-semibold tabular-nums {highlight
      ? 'text-primary'
      : 'text-surface-content'}"
    title={text}
  >
    {#if /\d/.test(text)}
      <RollingNumber value={text} />
    {:else}
      {text}
    {/if}
  </div>
</div>
