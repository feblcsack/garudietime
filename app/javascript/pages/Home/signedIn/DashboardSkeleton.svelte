<script lang="ts">
  const six = Array.from({ length: 6 });
</script>

<div class="flex flex-col gap-6 w-full animate-pulse">
  <div class="grid grid-cols-2 sm:grid-cols-3 lg:grid-cols-6 gap-3 mb-2">
    {#each six as _}
      <div class="flex-1 min-w-37.5 min-h-10">
        <div class="h-3 w-16 bg-darkless rounded mb-1.5"></div>
        <div class="h-10 w-full bg-darkless rounded-lg"></div>
      </div>
    {/each}
  </div>
  <div class="grid grid-cols-2 gap-3 md:grid-cols-5">
    <div
      class="gt-panel gt-panel-accent col-span-2 min-h-48 md:row-span-2"
    ></div>
    {#each Array.from({ length: 5 }) as _, i}
      <div class="gt-panel min-h-23.5 p-4 {i === 4 ? 'md:col-span-2' : ''}">
        <div class="mb-3 h-3 w-16 rounded bg-darkless"></div>
        <div class="h-5 w-24 rounded bg-darkless"></div>
      </div>
    {/each}
  </div>
  <div class="grid w-full grid-cols-1 gap-4 lg:grid-cols-2">
    {#each Array.from({ length: 4 }) as _}
      <div class="gt-panel h-48"></div>
    {/each}
    <div class="gt-panel h-48 lg:col-span-2"></div>
  </div>
</div>
