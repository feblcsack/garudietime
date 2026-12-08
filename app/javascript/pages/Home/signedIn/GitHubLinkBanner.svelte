<script lang="ts">
  import GithubIcon from "../../../components/ui/GithubIcon.svelte";
  import { sessions } from "../../../api";
</script>

<div
  class="gt-panel mb-3 flex flex-wrap items-center justify-between gap-3 px-4 py-3 text-sm"
>
  <div class="flex min-w-0 items-center gap-2.5">
    <GithubIcon size={18} class="shrink-0 text-secondary" />
    <span class="text-surface-content"
      >Connect GitHub to join leaderboards and link your projects</span
    >
  </div>
  <a
    href={sessions.githubNew.path()}
    class="shrink-0 rounded-lg bg-primary px-3 py-1.5 font-semibold text-on-primary"
    >Connect GitHub</a
  >
</div>
