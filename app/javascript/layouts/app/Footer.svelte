<script lang="ts">
  import plur from "plur";
  import type { Footer } from "../../types";
  import { sessions } from "../../api";

  let {
    footer,
    showStopImpersonating,
  }: {
    footer: Footer;
    showStopImpersonating: boolean;
  } = $props();

  const stopImpersonatingPath = sessions.stopImpersonating.path();

  const graphTitle = (hourIndex: number, users: number) => {
    const hoursAgo = hourIndex + 1;
    return `${hoursAgo} ${plur("hour", hoursAgo)} ago, ${users} ${plur("person", users)} logged time.`;
  };

  const statsText = $derived(
    `${footer.heartbeat_recent_count} ${plur("heartbeat", footer.heartbeat_recent_count)} (${footer.heartbeat_recent_imported_count} imported) in the past 24 hours.${footer.query_stats ? ` (DB: ${footer.query_stats.count} ${plur("query", footer.query_stats.count)}, ${footer.query_stats.cache_count} cached)` : ""}`,
  );
</script>

<footer
  class="relative mt-12 mb-5 w-full border-t border-[var(--gt-line)] p-2.5 pt-5 text-center text-xs text-text-muted"
>
  <div class="container mx-auto">
    <p>
      Build <a
        href={footer.commit_link}
        class="text-inherit underline opacity-80 hover:opacity-100 transition-opacity duration-200"
        >{footer.git_version}</a
      >
      from {footer.server_start_time_ago} ago. {statsText}
    </p>
    {#if showStopImpersonating}
      <a
        href={stopImpersonatingPath}
        class="text-primary font-bold hover:text-red transition-colors duration-200"
        >Stop impersonating</a
      >
    {/if}
  </div>
  <div class="mt-4 flex flex-row items-end gap-2">
    {#each footer.active_users_graph as hour, i}
      <div
        class="max-h-10 min-w-2.5 grow rounded-t-sm bg-primary opacity-20 transition-opacity hover:opacity-60"
        title={graphTitle(i, hour.users)}
        style={`height: ${hour.height}px`}
      ></div>
    {/each}
  </div>
</footer>
