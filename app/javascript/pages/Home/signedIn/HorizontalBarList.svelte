<script lang="ts">
  import { onMount } from "svelte";
  import { secondsToDisplay, percentOf, logScale } from "./utils";
  import { reveal } from "../../../components/motion/reveal";

  let {
    title,
    entries,
    empty_message = "No data yet.",
    useLogScale = false,
  }: {
    title: string;
    entries: [string, number][];
    empty_message?: string;
    useLogScale?: boolean;
  } = $props();

  const maxVal = $derived(Math.max(...entries.map(([_, v]) => v || 0), 1));
  const barWidth = (s: number) =>
    useLogScale ? logScale(s, maxVal) : percentOf(s, maxVal);

  // Bars start empty and grow one after another; later data changes retarget.
  let grown = $state(false);
  onMount(() => {
    const frame = requestAnimationFrame(() => (grown = true));
    return () => cancelAnimationFrame(frame);
  });
</script>

<div use:reveal class="gt-panel flex h-full flex-col p-6">
  <h3 class="mb-4 text-base font-bold text-surface-content">{title}</h3>
  {#if entries.length > 0}
    <div
      class="custom-scrollbar max-h-80 flex-1 space-y-3 overflow-y-auto pr-2"
    >
      {#each entries as [label, seconds], i (label)}
        <div class="group">
          <div class="mb-1 flex items-baseline justify-between gap-3 text-xs">
            <span class="truncate font-semibold" title={label}>{label}</span>
            <span class="shrink-0 tabular-nums text-muted">
              {secondsToDisplay(seconds)}
            </span>
          </div>
          <div class="h-2 overflow-hidden rounded-full bg-surface-100">
            <div
              class="motion-bar h-full rounded-r-full bg-primary opacity-85 group-hover:opacity-100"
              style:width={grown ? `${Math.max(barWidth(seconds), 2)}%` : "0%"}
              style:--motion-delay={`${i * 30}ms`}
            ></div>
          </div>
        </div>
      {/each}
    </div>
  {:else}
    <p class="text-sm italic text-muted">{empty_message}</p>
  {/if}
</div>
