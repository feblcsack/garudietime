<script lang="ts">
  import type { Snippet } from "svelte";
  import BlurText from "./BlurText.svelte";

  let {
    title,
    eyebrow,
    description = "",
    actions,
    children,
    class: className = "",
  }: {
    title: string;
    eyebrow: string;
    description?: string;
    actions?: Snippet;
    children?: Snippet;
    class?: string;
  } = $props();
</script>

<header class={`mb-6 border-b border-[var(--gt-line)] pb-5 ${className}`}>
  <div class="flex flex-wrap items-end justify-between gap-4">
    <div class="min-w-0">
      <p class="gt-eyebrow mb-2 flex items-center gap-2">
        <span class="gt-diamond"></span>{eyebrow}
      </p>
      <h1 class="text-2xl text-surface-content sm:text-3xl">
        <BlurText text={title} />
      </h1>
      {#if description}
        <p class="mt-2 max-w-2xl text-sm text-muted">{description}</p>
      {/if}
      {@render children?.()}
    </div>
    {#if actions}
      <div class="flex shrink-0 flex-wrap gap-2">{@render actions()}</div>
    {/if}
  </div>
</header>
