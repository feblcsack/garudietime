<script lang="ts">
  import { Icon, ArrowDownTray } from "svelte-hero-icons";
  import type { VscodeExtension } from "../../types";
  import PageHeader from "../../components/ui/PageHeader.svelte";

  let {
    page_title,
    vscode_extension,
  }: { page_title: string; vscode_extension: VscodeExtension } = $props();

  type Extension = {
    name: string;
    source?: string;
    description: string;
    install: string;
    buttonLabel?: string;
  };

  const EXTENSIONS: Extension[] = $derived([
    {
      name: `VS Code: ${vscode_extension.name}`,
      description: vscode_extension.own
        ? "Tracks your time in VS Code and sends it to GarudieTime."
        : "Tracks your time in VS Code. Connect it with GarudieTime Setup, not with its own login button.",
      install: `https://marketplace.visualstudio.com/items?itemName=${vscode_extension.id}`,
    },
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
  ]);
</script>

<svelte:head><title>{page_title}</title></svelte:head>

<div>
  <PageHeader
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
          {#if ext.source}
            <a
              href={ext.source}
              target="_blank"
              rel="noopener noreferrer"
              class="flex items-center justify-center gap-2 px-4 py-2 rounded bg-surface-200 text-surface-content font-medium text-sm hover:bg-surface-300 transition-colors"
            >
              Source
            </a>
          {/if}
        </div>
      </div>
    {/each}
  </div>
</div>
