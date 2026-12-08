<script lang="ts">
  import { arc as d3Arc, pie as d3Pie, type PieArcDatum } from "d3-shape";
  import { Spring } from "svelte/motion";
  import { fade } from "svelte/transition";
  import Button from "../../../components/Button.svelte";
  import {
    secondsToDisplay,
    CHART_COLORS as FALLBACK_COLORS,
    OTHER_COLOR,
  } from "./utils";

  type ChartDatum = { name: string; value: number };

  const SIZE = 200;
  const MAX_SLICES = 8;
  const FOLDED = "Everything else";

  let {
    title,
    stats,
    colorMap = {},
  }: {
    title: string;
    stats: Record<string, number>;
    colorMap?: Record<string, string>;
  } = $props();

  const data = $derived.by(() => {
    const entries = Object.entries(stats)
      .map(([name, value]) => ({ name, value }))
      .sort((x, y) => y.value - x.value);
    if (entries.length <= MAX_SLICES) return entries;
    const rest = entries.slice(MAX_SLICES - 1);
    return [
      ...entries.slice(0, MAX_SLICES - 1),
      { name: FOLDED, value: rest.reduce((sum, d) => sum + d.value, 0) },
    ];
  });

  const total = $derived(data.reduce((sum, d) => sum + d.value, 0));
  const percent = (value: number) =>
    total ? Math.round((value / total) * 100) : 0;

  let selectedName = $state<string | null>(null);
  let highlightedName = $state<string | null>(null);
  let tooltip = $state<{
    datum: ChartDatum;
    color: string;
    x: number;
    y: number;
  } | null>(null);
  let hideTimeout: ReturnType<typeof setTimeout> | undefined;

  const tooltipX = new Spring<number | null>(null);
  const tooltipY = new Spring<number | null>(null);

  const colorFor = (datum: ChartDatum) => {
    if (datum.name === FOLDED) return OTHER_COLOR;
    const index = data.findIndex((item) => item.name === datum.name);
    return colorMap[datum.name] || FALLBACK_COLORS[index];
  };

  const visibleData = $derived(
    selectedName ? data.filter((datum) => datum.name === selectedName) : data,
  );
  const focused = $derived(
    data.find((d) => d.name === (highlightedName ?? selectedName)),
  );

  const arcs = $derived.by(() => {
    const arc = d3Arc<PieArcDatum<ChartDatum>>()
      .innerRadius(SIZE / 2 - 26)
      .outerRadius(SIZE / 2);

    return d3Pie<ChartDatum>()
      .sort(null)
      .value((datum) => datum.value)(visibleData)
      .map((datum) => ({
        datum: datum.data,
        color: colorFor(datum.data),
        path: arc(datum) ?? "",
      }));
  });

  $effect(() => {
    if (selectedName && !data.some((datum) => datum.name === selectedName)) {
      selectedName = null;
    }
  });

  $effect(() => {
    data;

    if (hideTimeout) clearTimeout(hideTimeout);
    hideTimeout = undefined;
    highlightedName = null;
    tooltip = null;

    return () => {
      if (hideTimeout) clearTimeout(hideTimeout);
    };
  });

  $effect(() => {
    if (tooltip) {
      tooltipX.set(tooltip.x, { instant: tooltipX.target === null });
      tooltipY.set(tooltip.y, { instant: tooltipY.target === null });
    }
  });

  const tooltipPosition = (event: PointerEvent | FocusEvent) => {
    if (event instanceof PointerEvent) {
      return {
        x: Math.min(event.clientX + 10, window.innerWidth - 150),
        y: Math.min(event.clientY + 10, window.innerHeight - 50),
      };
    }

    const rect = (
      event.currentTarget as SVGPathElement
    ).getBoundingClientRect();
    return {
      x: rect.left + rect.width / 2 + 10,
      y: rect.top + rect.height / 2,
    };
  };

  const showTooltip = (
    event: PointerEvent | FocusEvent,
    datum: ChartDatum,
    color: string,
  ) => {
    if (hideTimeout) clearTimeout(hideTimeout);
    highlightedName = datum.name;
    tooltip = { datum, color, ...tooltipPosition(event) };
  };

  const hideTooltip = () => {
    if (hideTimeout) clearTimeout(hideTimeout);
    hideTimeout = setTimeout(() => {
      hideTimeout = undefined;
      highlightedName = null;
      tooltip = null;
    });
  };

  const toggleSelection = (name: string) => {
    selectedName = selectedName === name ? null : name;
    hideTooltip();
  };
</script>

<div class="gt-panel flex h-full min-w-0 flex-col p-4">
  <h2 class="mb-3 text-sm font-semibold text-surface-content">{title}</h2>
  <div class="hackatime-pie-chart min-w-0 flex-1">
    {#if data.length > 0}
      <div
        class="flex h-full flex-col items-center gap-3 sm:flex-row lg:flex-col xl:flex-row"
      >
        <div class="relative h-32 w-32 shrink-0">
          <svg
            class="h-full w-full"
            viewBox={`0 0 ${SIZE} ${SIZE}`}
            role="img"
            aria-label={title}
          >
            <g transform={`translate(${SIZE / 2}, ${SIZE / 2})`}>
              {#each arcs as arc (arc.datum.name)}
                <path
                  data-pie-slice={arc.datum.name}
                  d={arc.path}
                  style:fill={arc.color}
                  class="stroke-surface stroke-2 transition-opacity duration-100"
                  opacity={highlightedName === null ||
                  highlightedName === arc.datum.name
                    ? 1
                    : 0.4}
                  role="img"
                  aria-label={`${arc.datum.name}: ${secondsToDisplay(arc.datum.value)}`}
                  onpointerenter={(event) =>
                    showTooltip(event, arc.datum, arc.color)}
                  onpointermove={(event) =>
                    showTooltip(event, arc.datum, arc.color)}
                  onpointerdown={(event) =>
                    showTooltip(event, arc.datum, arc.color)}
                  onpointerleave={hideTooltip}
                  onpointercancel={hideTooltip}
                />
              {/each}
            </g>
          </svg>
          <div
            class="pointer-events-none absolute inset-0 flex flex-col items-center justify-center px-5 text-center"
          >
            <span class="text-sm font-semibold tabular-nums">
              {secondsToDisplay(focused?.value ?? total)}
            </span>
            <span class="w-full truncate text-xs text-muted">
              {focused?.name ?? "total"}
            </span>
          </div>
        </div>

        <div data-pie-legend class="w-full min-w-0 space-y-0.5">
          {#each data as datum (datum.name)}
            <Button
              unstyled
              class={`flex w-full items-center gap-2 rounded px-2 py-1 text-left text-xs transition-colors hover:bg-surface-100 ${selectedName !== null && selectedName !== datum.name ? "opacity-30" : ""}`}
              aria-pressed={selectedName === datum.name}
              aria-label={`${datum.name}: ${secondsToDisplay(datum.value)}`}
              onclick={() => toggleSelection(datum.name)}
              onfocus={(event: FocusEvent) =>
                showTooltip(event, datum, colorFor(datum))}
              onblur={hideTooltip}
            >
              <span
                class="h-2 w-2 shrink-0 rounded-[2px]"
                style:background-color={colorFor(datum)}
              ></span>
              <span class="min-w-0 flex-1 truncate font-medium"
                >{datum.name}</span
              >
              <span class="tabular-nums text-muted"
                >{percent(datum.value)}%</span
              >
            </Button>
          {/each}
        </div>
      </div>
    {/if}
  </div>
</div>

{#if tooltip}
  <div
    class="pointer-events-none fixed z-50 select-none"
    style:left={`${tooltipX.current ?? tooltip.x}px`}
    style:top={`${tooltipY.current ?? tooltip.y}px`}
    role="tooltip"
    transition:fade={{ duration: 100 }}
  >
    <div
      class="lc-tooltip-container flex items-center gap-2 rounded-sm px-2 py-1 text-sm leading-5 shadow-sm backdrop-blur-[2px]"
      data-variant="default"
    >
      <span
        class="h-2 w-2 shrink-0 rounded-full"
        style:background-color={tooltip.color}
      ></span>
      <span class="text-surface-content/75">{tooltip.datum.name}</span>
      <span class="tabular-nums">
        {secondsToDisplay(tooltip.datum.value)}
      </span>
    </div>
  </div>
{/if}
