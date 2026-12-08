<script lang="ts">
  import type { Snippet } from "svelte";

  let {
    title,
    description = "",
    actions,
    children,
    class: className = "",
  }: {
    title: string;
    description?: string;
    actions?: Snippet;
    children?: Snippet;
    class?: string;
  } = $props();
</script>

<header class={`mb-4 ${className}`}>
  <div class="flex flex-wrap items-end justify-between gap-3">
    <div class="min-w-0">
      <h1 class="text-xl text-surface-content">{title}</h1>
      {#if description}
        <p class="mt-1 max-w-2xl text-sm text-secondary">{description}</p>
      {/if}
      {@render children?.()}
    </div>
    {#if actions}
      <div class="flex shrink-0 flex-wrap gap-2">{@render actions()}</div>
    {/if}
  </div>
</header>
