<script lang="ts">
  import { Deferred, router } from "@inertiajs/svelte";
  import type {
    ActivityGraphData,
    FilterableDashboardData,
    TodayStats,
    ProgrammingGoalProgress,
  } from "../../types/index";
  import BlurText from "../../components/ui/BlurText.svelte";
  import Garudie from "../../components/ui/Garudie.svelte";
  import BanNotice from "./signedIn/BanNotice.svelte";
  import GitHubLinkBanner from "./signedIn/GitHubLinkBanner.svelte";
  import SetupNotice from "./signedIn/SetupNotice.svelte";
  import TodaySentence from "./signedIn/TodaySentence.svelte";
  import TodaySentenceSkeleton from "./signedIn/TodaySentenceSkeleton.svelte";
  import Dashboard from "./signedIn/Dashboard.svelte";
  import DashboardSkeleton from "./signedIn/DashboardSkeleton.svelte";
  import ActivityGraph from "./signedIn/ActivityGraph.svelte";
  import ActivityGraphSkeleton from "./signedIn/ActivityGraphSkeleton.svelte";

  let {
    flavor_text,
    trust_level_red,
    show_wakatime_setup_notice,
    github_uid_blank,
    dashboard_stats,
  }: {
    flavor_text: string;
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
  <header class="gt-hero mb-6 px-6 py-8 sm:px-10 sm:py-10">
    <div class="flex items-center justify-between gap-6">
      <div class="min-w-0">
        <p class="gt-eyebrow">GarudieTime // dashboard</p>
        <h1 class="mt-3 text-2xl sm:text-4xl">
          <BlurText text="Keep track of your coding time" />
        </h1>
        <div class="mt-3 text-sm text-[#c4a9ff] sm:text-base">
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
        <p class="mt-4 text-xs italic text-[#eae6ff]/60">
          {@html flavor_text}
        </p>
      </div>
      <Garudie pose="laptop" class="hidden w-36 shrink-0 md:block lg:w-44" />
    </div>
  </header>

  {#if trust_level_red}<BanNotice />{/if}

  {#if show_wakatime_setup_notice}
    <SetupNotice />
  {:else if github_uid_blank}
    <GitHubLinkBanner />
  {/if}

  <Deferred data="dashboard_stats">
    {#snippet fallback()}
      <div class="flex flex-col gap-8">
        <DashboardSkeleton />
        <ActivityGraphSkeleton />
      </div>
    {/snippet}

    {#snippet children({ reloading })}
      <div class="flex flex-col gap-6" class:opacity-60={reloading}>
        {#if dashboard_stats?.filterable_dashboard_data}
          <Dashboard
            data={dashboard_stats.filterable_dashboard_data}
            activityGraph={dashboard_stats.activity_graph}
            programmingGoalsProgress={dashboard_stats?.programming_goals_progress ||
              []}
            onFiltersChange={refreshDashboardData}
          />
        {/if}

        <!-- {#if dashboard_stats?.activity_graph}
          <ActivityGraph data={dashboard_stats.activity_graph} />
        {/if} -->
      </div>
    {/snippet}
  </Deferred>
</div>
