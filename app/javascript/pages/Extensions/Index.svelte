<script lang="ts">
  import { Icon, ArrowDownTray } from "svelte-hero-icons";
  import PageHeader from "../../components/ui/PageHeader.svelte";

  let { page_title }: { page_title: string } = $props();

  const EXTENSIONS: {
    name: string;
    source: string;
    description: string;
    install: string;
    buttonLabel?: string;
  }[] = [
    {
      name: "GarudieTime Setup",
      source: "https://github.com/feblcsack/garudietime-setup",
      description:
        "One command that connects every editor on your computer to GarudieTime. Runs on Mac, Windows and Linux.",
      install: "https://github.com/feblcsack/garudietime-setup/releases",
    },
    {
      name: "WakaTime CLI",
      source: "https://github.com/wakatime/wakatime-cli",
      description:
        "The open source command line tool behind the editor plugins. Useful for editors without a plugin of their own.",
      install: "https://github.com/wakatime/wakatime-cli/releases",
    },
  ];
</script>

<svelte:head><title>{page_title}</title></svelte:head>

<div>
  <PageHeader
    eyebrow="Tools"
    title="Extensions"
    description="Tools that work alongside your GarudieTime account."
  />

  <div class="grid grid-cols-1 md:grid-cols-2 gap-4">
    {#each EXTENSIONS as ext}
      <div
        class="gt-panel flex flex-col p-5 hover:border-surface-300 transition-colors"
      >
        <h2 class="text-xl font-bold text-surface-content mb-1">{ext.name}</h2>
        <p class="text-muted text-sm leading-relaxed mb-6 flex-1">
          {ext.description}
        </p>
        <div class="grid grid-cols-2 gap-3 mt-auto">
          <a
            href={ext.install}
            target="_blank"
            rel="noopener noreferrer"
            class="flex items-center justify-center gap-2 px-4 py-2 rounded bg-primary text-on-primary font-medium text-sm hover:opacity-90 transition-opacity"
          >
            <span>{ext.buttonLabel ?? "Install"}</span>
            <Icon src={ArrowDownTray} size="16" />
          </a>
          <a
            href={ext.source}
            target="_blank"
            rel="noopener noreferrer"
            class="flex items-center justify-center gap-2 px-4 py-2 rounded bg-surface-200 text-surface-content font-medium text-sm hover:bg-surface-300 transition-colors"
          >
            Source
          </a>
        </div>
      </div>
    {/each}
  </div>
</div>
