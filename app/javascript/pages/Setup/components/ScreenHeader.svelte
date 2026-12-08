<script lang="ts">
  import Garudie from "../../../components/ui/Garudie.svelte";
  import type { Pose } from "../../../components/ui/types";

  interface Props {
    pose: Pose;
    title: string;
    subtitle?: string;
    html?: string;
  }

  let { pose, title, subtitle, html }: Props = $props();
</script>

<div class="text-center">
  <Garudie {pose} class="mx-auto mb-3 w-16" />
  <h1 class="mx-auto max-w-[35ch] text-xl text-balance sm:text-2xl">{title}</h1>
  {#if subtitle}
    <p class="mx-auto mt-2 max-w-[48ch] text-sm text-pretty text-secondary">
      {subtitle}
    </p>
  {/if}
  {#if html}
    <p class="mx-auto mt-2 max-w-[48ch] text-sm text-pretty text-secondary">
      {@html html}
    </p>
  {/if}
</div>
