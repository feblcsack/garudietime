<script lang="ts">
  import type { Footer } from "../../types";
  import { sessions } from "../../api";

  let {
    footer,
    showStopImpersonating,
  }: { footer: Footer; showStopImpersonating: boolean } = $props();

  const stopImpersonatingPath = sessions.stopImpersonating.path();
</script>

<footer class="mt-8 mb-4 flex gap-4 text-xs text-text-muted">
  <p>
    GarudieTime build
    <a
      href={footer.commit_link}
      class="underline transition-colors hover:text-primary"
      >{footer.git_version}</a
    >
  </p>
  {#if showStopImpersonating}
    <a href={stopImpersonatingPath} class="font-semibold text-primary"
      >Stop impersonating</a
    >
  {/if}
</footer>
