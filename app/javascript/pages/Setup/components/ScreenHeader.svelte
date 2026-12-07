<script lang="ts">
  import BlurText from "../../../components/ui/BlurText.svelte";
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
  <Garudie {pose} class="mx-auto mb-4 w-24 sm:w-28" />
  <p class="gt-eyebrow mb-3 flex items-center justify-center gap-2">
    <span class="gt-diamond"></span>Editor setup<span class="gt-diamond"></span>
  </p>
  <h1 class="gt-display mx-auto max-w-[35ch] text-2xl text-balance sm:text-4xl">
    <BlurText text={title} />
  </h1>
  {#if subtitle}
    <p class="mx-auto mt-3 max-w-[48ch] text-base text-pretty text-secondary">
      {subtitle}
    </p>
  {/if}
  {#if html}
    <p class="mx-auto mt-3 max-w-[48ch] text-base text-pretty text-secondary">
      {@html html}
    </p>
  {/if}
</div>
