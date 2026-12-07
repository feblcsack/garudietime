<script lang="ts">
  import type { Snippet } from "svelte";

  let {
    id,
    eyebrow,
    title,
    description = "",
    children,
  }: {
    id?: string;
    eyebrow: string;
    title: string;
    description?: string;
    children: Snippet;
  } = $props();
</script>

<section
  {id}
  class="w-full scroll-mt-24 border-t border-[var(--gt-line)] py-20"
>
  <div class="mx-auto max-w-[1100px] px-6">
    <div class="mx-auto mb-12 max-w-2xl text-center">
      <p class="gt-eyebrow mb-3 flex items-center justify-center gap-2">
        <span class="gt-diamond"></span>{eyebrow}<span class="gt-diamond"
        ></span>
      </p>
      <h2 class="gt-display text-3xl text-surface-content md:text-4xl">
        {title}
      </h2>
      {#if description}
        <p class="mt-4 text-lg text-pretty text-secondary">{description}</p>
      {/if}
    </div>
    {@render children()}
  </div>
</section>
