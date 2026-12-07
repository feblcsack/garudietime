<script lang="ts">
  // Words arrive one by one out of a blur (reactbits.dev "Blur Text").
  let { text, delay = 0 }: { text: string; delay?: number } = $props();

  const words = $derived(text.split(" "));
</script>

{#each words as word, i (i)}
  <span
    class="gt-blur-word inline-block"
    style:animation-delay={`${delay + i * 70}ms`}>{word}</span
  >{i < words.length - 1 ? " " : ""}
{/each}
