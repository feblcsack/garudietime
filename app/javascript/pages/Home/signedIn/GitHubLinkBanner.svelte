<script lang="ts">
  import GithubIcon from "../../../components/ui/GithubIcon.svelte";
  import { sessions } from "../../../api";
</script>

<div class="gt-panel mb-6 p-4 md:p-5">
  <div
    class="flex flex-col gap-3 md:flex-row md:items-center md:justify-between"
  >
    <div class="flex items-center gap-3 min-w-0">
      <GithubIcon size={24} class="text-surface-content shrink-0" />
      <span class="text-surface-content"
        >Link your GitHub account to unlock project linking, show what you're
        working on, and qualify for leaderboards!</span
      >
    </div>
    <a
      href={sessions.githubNew.path()}
      class="w-full shrink-0 rounded-md bg-primary px-4 py-2 text-center font-semibold text-on-primary md:w-fit"
      >Connect GitHub</a
    >
  </div>
</div>
