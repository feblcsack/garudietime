<script lang="ts">
  import RollingDigit from "./RollingDigit.svelte";

  // Rolls each digit of a formatted value like "3h 23m" or "1,204" into place,
  // right to left, so a carry ripples like an odometer.
  let {
    value,
    stagger = 70,
    delay = 0,
  }: { value: string | number; stagger?: number; delay?: number } = $props();

  const chars = $derived(Array.from(String(value)));
</script>

<span class="inline-flex items-baseline">
  <span class="sr-only">{value}</span>
  <span class="inline-flex items-baseline" aria-hidden="true">
    {#each chars as char, i (chars.length - i)}
      {#if /\d/.test(char)}
        <RollingDigit
          digit={Number(char)}
          delay={delay + (chars.length - 1 - i) * stagger}
        />
      {:else}
        <span class="whitespace-pre">{char}</span>
      {/if}
    {/each}
  </span>
</span>
