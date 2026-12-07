<script lang="ts">
  import { Spring, prefersReducedMotion } from "svelte/motion";

  let { digit, delay = 0 }: { digit: number; delay?: number } = $props();

  // 9 above 0 and 0 below 9 keep the spring's overshoot from showing a gap.
  const STRIP = [9, 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0];
  const position = new Spring(0, { stiffness: 0.09, damping: 0.42 });

  $effect(() => {
    const target = digit;
    if (prefersReducedMotion.current) {
      position.set(target, { instant: true });
      return;
    }
    const timer = setTimeout(() => position.set(target), delay);
    return () => clearTimeout(timer);
  });
</script>

<span class="relative inline-block h-[1.2em] overflow-hidden tabular-nums">
  <span
    class="flex flex-col will-change-transform"
    style:transform={`translateY(${-(position.current + 1) * 1.2}em)`}
  >
    {#each STRIP as n, i (i)}
      <span class="block h-[1.2em] leading-[1.2em]">{n}</span>
    {/each}
  </span>
</span>
