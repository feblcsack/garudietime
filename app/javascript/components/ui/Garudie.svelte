<script lang="ts">
  import type { Pose } from "./types";

  let { pose, class: className = "w-32" }: { pose: Pose; class?: string } =
    $props();
</script>

<img
  src={`/images/garudie/garudie-${pose}.png`}
  alt=""
  aria-hidden="true"
  class={`gt-float pointer-events-none h-auto select-none ${className}`}
/>
