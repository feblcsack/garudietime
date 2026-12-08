<script lang="ts">
  import { secondsToDisplay } from "./utils";
  import StatCard from "./StatCard.svelte";
  import HorizontalBarList from "./HorizontalBarList.svelte";
  import PieChart from "./PieChart.svelte";
  import ProjectTimelineChart from "./ProjectTimelineChart.svelte";
  import CodingRhythm from "./CodingRhythm.svelte";
  import CodingTimeCard from "./CodingTimeCard.svelte";
  import AiCodingMeter from "./AiCodingMeter.svelte";
  import IntervalSelect from "./IntervalSelect.svelte";
  import MultiSelect from "./MultiSelect.svelte";
  import GoalsProgressCard from "./GoalsProgressCard.svelte";
  import type { ProgrammingGoalProgress } from "../../../types/index";

  let {
    data,
    programmingGoalsProgress = [],
    onFiltersChange,
    showFilters = true,
    showGoals = true,
    activityGraph,
  }: {
    data: Record<string, any>;
    programmingGoalsProgress?: ProgrammingGoalProgress[];
    onFiltersChange?: (search: string) => void;
    showFilters?: boolean;
    showGoals?: boolean;
    activityGraph?: {
      start_date: string;
      end_date: string;
      duration_by_date: Record<string, number>;
      busiest_day_seconds: number;
      timezone_label: string;
    };
  } = $props();

  const dict = (k: string) => (data[k] || {}) as Record<string, number>;
  const langStats = $derived(dict("language_stats"));
  const editorStats = $derived(dict("editor_stats"));
  const osStats = $derived(dict("operating_system_stats"));
  const projectEntries = $derived(
    Object.entries(data.project_durations || {}) as [string, number][],
  );
  const weeklyStats = $derived(
    (data.weekly_project_stats || {}) as Record<string, Record<string, number>>,
  );

  const capitalize = (s: string) =>
    s ? s.charAt(0).toUpperCase() + s.slice(1) : "";

  function applyFilters(overrides: Record<string, string>) {
    const current = new URL(window.location.href);
    for (const [k, v] of Object.entries(overrides)) {
      if (v) current.searchParams.set(k, v);
      else current.searchParams.delete(k);
    }
    onFiltersChange?.(current.search);
  }

  const onIntervalChange = (interval: string, from: string, to: string) =>
    from || to
      ? applyFilters({ interval: "custom", from, to })
      : applyFilters({ interval, from: "", to: "" });

  const onFilterChange = (param: string, selected: string[]) =>
    applyFilters({ [param]: selected.join(",") });

  const FILTERS = [
    { label: "Project", param: "project" },
    { label: "Language", param: "language" },
    { label: "OS", param: "operating_system" },
    { label: "Editor", param: "editor" },
    { label: "Category", param: "category" },
  ] as const;

  const STAT_KEYS = [
    ["Top project", "top_project", "None"],
    ["Top language", "top_language", "Unknown"],
    ["Top editor", "top_editor", "Unknown"],
    ["Top OS", "top_operating_system", "Unknown"],
    ["Top category", "top_category", "Unknown"],
  ] as const;
</script>

<div class="flex w-full min-w-0 flex-col gap-3">
  {#if showFilters}
    <div class="grid min-w-0 grid-cols-2 gap-2 sm:grid-cols-3 xl:grid-cols-6">
      <IntervalSelect
        selected={data.selected_interval || ""}
        from={data.selected_from || ""}
        to={data.selected_to || ""}
        onchange={onIntervalChange}
      />
      {#each FILTERS as { label, param }}
        <MultiSelect
          {label}
          values={data[param] || []}
          selected={data[`selected_${param}`] || []}
          onchange={(s) => onFilterChange(param, s)}
        />
      {/each}
    </div>
  {/if}

  <div class="grid min-w-0 grid-cols-2 gap-3 md:grid-cols-3 xl:grid-cols-6">
    <StatCard
      label="Total time"
      value={secondsToDisplay(data.total_time)}
      highlight
    />
    {#each STAT_KEYS as [label, valueKey, fallback] (valueKey)}
      <StatCard
        {label}
        value={(valueKey === "top_category" && data[valueKey] === "ai coding"
          ? "AI coding"
          : valueKey === "top_category"
            ? capitalize(data[valueKey])
            : data[valueKey]) || fallback}
      />
    {/each}
  </div>

  {#if showGoals}
    <GoalsProgressCard goals={programmingGoalsProgress} />
  {/if}

  <div class="grid min-w-0 grid-cols-1 gap-3 lg:grid-cols-3">
    <div class="min-w-0 lg:col-span-2">
      <ProjectTimelineChart {weeklyStats} />
    </div>
    <HorizontalBarList
      title="Projects"
      entries={projectEntries}
      empty_message="No projects yet"
      useLogScale
    />

    {#if Object.keys(langStats).length > 0}
      <PieChart
        title="Languages"
        stats={langStats}
        colorMap={data.language_colors || {}}
      />
    {/if}
    {#if Object.keys(editorStats).length > 0}
      <PieChart title="Editors" stats={editorStats} />
    {/if}
    {#if Object.keys(osStats).length > 0}
      <PieChart title="Operating systems" stats={osStats} />
    {/if}

    {#if data.coding_rhythm}
      <div class="min-w-0 lg:col-span-3">
        <CodingRhythm data={data.coding_rhythm} />
      </div>
    {/if}

    {#if activityGraph}
      <div
        class="min-w-0 {data.coding_category_stats
          ? 'lg:col-span-2'
          : 'lg:col-span-3'}"
      >
        <CodingTimeCard
          {activityGraph}
          periodAverage={data.coding_time_average}
        />
      </div>
    {/if}
    {#if data.coding_category_stats}
      <AiCodingMeter stats={data.coding_category_stats} />
    {/if}
  </div>
</div>
