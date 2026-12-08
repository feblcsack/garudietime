<script lang="ts">
  import type { Snippet } from "svelte";

  let {
    id,
    title,
    description = "",
    children,
  }: {
    id?: string;
    title: string;
    description?: string;
    children: Snippet;
  } = $props();
</script>

<section {id} class="w-full scroll-mt-24 px-6 py-12">
  <div class="mx-auto max-w-[960px]">
    <div class="mb-8 max-w-xl">
      <h2 class="text-2xl font-semibold text-surface-content md:text-3xl">
        {title}
      </h2>
      {#if description}
        <p class="mt-2 text-pretty text-secondary">{description}</p>
      {/if}
    </div>
    {@render children()}
  </div>
</section>
