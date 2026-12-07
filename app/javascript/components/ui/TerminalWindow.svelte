<script lang="ts">
  import type { Snippet } from "svelte";

  let {
    title,
    children,
    actions,
    class: className = "",
  }: {
    title: string;
    children: Snippet;
    actions?: Snippet;
    class?: string;
  } = $props();
</script>

<div
  class={`overflow-hidden rounded-lg border border-[#c4a9ff] bg-[#0d0a14] text-left ${className}`}
>
  <div
    class="flex items-center gap-2 border-b border-[#2a2140] bg-[#171221] px-3 py-2"
  >
    <span class="h-2.5 w-2.5 rounded-full bg-[#ff5f57]"></span>
    <span class="h-2.5 w-2.5 rounded-full bg-[#febc2e]"></span>
    <span class="h-2.5 w-2.5 rounded-full bg-[#28c840]"></span>
    <span class="ml-2 truncate font-mono text-xs text-[#8a7faa]">{title}</span>
    {#if actions}
      <span class="ml-auto">{@render actions()}</span>
    {/if}
  </div>
  <div class="p-4 font-mono text-xs leading-6 text-[#d8cef0]">
    {@render children()}
  </div>
</div>
