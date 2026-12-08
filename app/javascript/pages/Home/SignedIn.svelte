<script lang="ts">
  import { Deferred, router } from "@inertiajs/svelte";
  import type {
    ActivityGraphData,
    FilterableDashboardData,
    TodayStats,
    ProgrammingGoalProgress,
  } from "../../types/index";
  import EventStrip from "./signedIn/EventStrip.svelte";
  import BanNotice from "./signedIn/BanNotice.svelte";
  import GitHubLinkBanner from "./signedIn/GitHubLinkBanner.svelte";
  import SetupNotice from "./signedIn/SetupNotice.svelte";
  import TodaySentence from "./signedIn/TodaySentence.svelte";
  import TodaySentenceSkeleton from "./signedIn/TodaySentenceSkeleton.svelte";
  import Dashboard from "./signedIn/Dashboard.svelte";
  import DashboardSkeleton from "./signedIn/DashboardSkeleton.svelte";
  import ActivityGraphSkeleton from "./signedIn/ActivityGraphSkeleton.svelte";

  let {
    event_seconds = null,
    trust_level_red,
    show_wakatime_setup_notice,
    github_uid_blank,
    dashboard_stats,
  }: {
    event_seconds?: number | null;
    trust_level_red: boolean;
    show_wakatime_setup_notice: boolean;
    github_uid_blank: boolean;
    dashboard_stats?: {
      filterable_dashboard_data: FilterableDashboardData;
      activity_graph: ActivityGraphData;
      today_stats: TodayStats;
      programming_goals_progress: ProgrammingGoalProgress[];
    };
  } = $props();

  function refreshDashboardData(search: string) {
    router.visit(`${window.location.pathname}${search}`, {
      only: ["dashboard_stats"],
      preserveState: true,
      preserveScroll: true,
      replace: true,
      async: true,
    });
  }
</script>

<svelte:head>
  <title>Dashboard | GarudieTime</title>
</svelte:head>

<div>
  <header class="mb-4">
    <h1 class="text-xl text-surface-content">Dashboard</h1>
    <div class="mt-1 text-sm text-secondary">
      <Deferred data="dashboard_stats">
        {#snippet fallback()}<TodaySentenceSkeleton />{/snippet}
        {#snippet children()}
          {#if dashboard_stats?.today_stats}
            {@const t = dashboard_stats.today_stats}
            <TodaySentence
              show_logged_time_sentence={t.show_logged_time_sentence}
              todays_duration_display={t.todays_duration_display}
              todays_languages={t.todays_languages}
              todays_editors={t.todays_editors}
            />
          {/if}
        {/snippet}
      </Deferred>
    </div>
  </header>

  <EventStrip seconds={event_seconds} />

  {#if trust_level_red}<BanNotice />{/if}

  {#if show_wakatime_setup_notice}
    <SetupNotice />
  {:else if github_uid_blank}
    <GitHubLinkBanner />
  {/if}

  <Deferred data="dashboard_stats">
    {#snippet fallback()}
      <div class="flex flex-col gap-3">
        <DashboardSkeleton />
        <ActivityGraphSkeleton />
      </div>
    {/snippet}

    {#snippet children({ reloading })}
      <div class="flex flex-col gap-3" class:opacity-60={reloading}>
        {#if dashboard_stats?.filterable_dashboard_data}
          <Dashboard
            data={dashboard_stats.filterable_dashboard_data}
            activityGraph={dashboard_stats.activity_graph}
            programmingGoalsProgress={dashboard_stats?.programming_goals_progress ||
              []}
            onFiltersChange={refreshDashboardData}
          />
        {/if}
      </div>
    {/snippet}
  </Deferred>
</div>
