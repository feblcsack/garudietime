<script lang="ts">
  import { page } from "@inertiajs/svelte";
  import { onMount } from "svelte";
  import { secondsToDisplay, percentOf } from "./utils";
  import type { HackathonEvent } from "../../../types/index";

  // seconds: time this user built inside the event window.
  let { seconds }: { seconds: number | null } = $props();

  const event = $derived(
    (page.props.layout as { event?: HackathonEvent | null })?.event,
  );

  let now = $state(Date.now());
  onMount(() => {
    const timer = setInterval(() => (now = Date.now()), 30_000);
    return () => clearInterval(timer);
  });

  const startsAt = $derived(event ? Date.parse(event.starts_at) : 0);
  const endsAt = $derived(event ? Date.parse(event.ends_at) : 0);

  function span(ms: number) {
    const minutes = Math.max(1, Math.round(ms / 60_000));
    const days = Math.floor(minutes / 1440);
    const hours = Math.floor((minutes % 1440) / 60);
    if (days > 0) return `${days}d ${hours}h`;
    return hours > 0 ? `${hours}h ${minutes % 60}m` : `${minutes}m`;
  }

  const status = $derived(
    now < startsAt
      ? `Starts in ${span(startsAt - now)}`
      : now < endsAt
        ? `${span(endsAt - now)} left`
        : "Ended",
  );
  const elapsed = $derived(
    Math.min(100, Math.max(0, percentOf(now - startsAt, endsAt - startsAt))),
  );
</script>

{#if event}
  <section class="gt-panel gt-panel-accent mb-3 overflow-hidden">
    <div class="flex flex-wrap items-center gap-x-4 gap-y-1 px-4 py-3 text-sm">
      <span class="font-semibold text-surface-content">{event.name}</span>
      <span class="text-secondary tabular-nums">{status}</span>
      {#if now >= startsAt}
        <span class="ml-auto text-secondary tabular-nums">
          You built
          <span class="font-semibold text-surface-content"
            >{secondsToDisplay(seconds ?? 0)}</span
          >
        </span>
      {/if}
    </div>
    <div class="h-1 bg-surface-100">
      <div class="h-full bg-primary" style:width={`${elapsed}%`}></div>
    </div>
  </section>
{/if}
