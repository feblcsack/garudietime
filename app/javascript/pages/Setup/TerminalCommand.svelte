<script lang="ts">
  import { untrack } from "svelte";
  import Button from "../../components/Button.svelte";
  import ScreenHeader from "./components/ScreenHeader.svelte";
  import SetupCodeBlock from "./components/SetupCodeBlock.svelte";
  import LoginWarning from "./components/LoginWarning.svelte";
  import type { VscodeExtension } from "../../types";

  interface Props {
    extension: VscodeExtension;
    apiKey: string;
    apiUrl: string;
    setupOs: string;
    onDone: () => void;
  }

  let { extension, apiKey, apiUrl, setupOs, onDone }: Props = $props();

  type OsKey = "windows" | "mac" | "linux" | "wsl";

  const OS_TABS: { key: OsKey; label: string }[] = [
    { key: "windows", label: "Windows" },
    { key: "mac", label: "macOS" },
    { key: "linux", label: "Linux" },
    { key: "wsl", label: "WSL" },
  ];

  function normalizeOs(value: string): OsKey {
    return value === "windows" || value === "mac" || value === "linux"
      ? value
      : "mac";
  }

  let os: OsKey = $state(untrack(() => normalizeOs(setupOs)));

  const macCmd = $derived(
    `curl -fsSL https://raw.githubusercontent.com/feblcsack/garudietime-setup/main/install.sh | bash -s -- ${apiKey} ${apiUrl}${extension.own ? ` --vscode-extension=${extension.id}` : ""}`,
  );
  const winCmd = $derived(
    `& ([scriptblock]::Create((irm https://raw.githubusercontent.com/feblcsack/garudietime-setup/main/install.ps1))) -ApiKey ${apiKey} -ApiUrl ${apiUrl}${extension.own ? ` -VsCodeExtension ${extension.id}` : ""}`,
  );

  const isWindows = $derived(os === "windows");
  const command = $derived(isWindows ? winCmd : macCmd);

  // How to open a terminal and paste, per operating system.
  const INSTRUCTIONS: Record<OsKey, { open: string; paste: string }> = {
    windows: {
      open: 'Open the Start menu, type "PowerShell", and open Windows PowerShell (or Windows Terminal).',
      paste: "right-click the window (or press Ctrl + V)",
    },
    mac: {
      open: 'Open Spotlight with ⌘ + Space, type "Terminal", and press Enter.',
      paste: "press ⌘ + V",
    },
    linux: {
      open: 'Open your terminal - try Ctrl + Alt + T, or search "Terminal" in your apps.',
      paste: "press Ctrl + Shift + V",
    },
    wsl: {
      open: "Open Windows Terminal (or PowerShell) and type wsl to drop into your Linux distro.",
      paste: "press Ctrl + Shift + V",
    },
  };

  const steps = $derived([
    INSTRUCTIONS[os].open,
    `Copy the command below, paste it into the terminal (${INSTRUCTIONS[os].paste}), then press Enter.`,
  ]);

  const toggleBase =
    "flex-1 cursor-pointer rounded px-3 py-2 text-sm font-semibold sm:px-4";
  const toggleClass = (value: string) =>
    `${toggleBase} ${os === value ? "bg-primary text-on-primary" : "text-secondary hover:text-surface-content"}`;
</script>

<div class="space-y-6">
  <ScreenHeader
    pose="rocket"
    title="Run the setup command"
    subtitle="It connects your editor to GarudieTime and installs the plugin for you"
  />

  <div class="mx-auto max-w-2xl space-y-4">
    <div class="gt-panel flex gap-1 p-2">
      {#each OS_TABS as tab (tab.key)}
        <button class={toggleClass(tab.key)} onclick={() => (os = tab.key)}>
          {tab.label}
        </button>
      {/each}
    </div>

    <ol class="space-y-3 text-left">
      {#each steps as instruction, index (index)}
        <li class="flex items-start gap-3">
          <span
            class="flex size-6 shrink-0 items-center justify-center rounded bg-primary text-xs font-bold text-on-primary"
          >
            {index + 1}
          </span>
          <span class="text-sm text-secondary">{instruction}</span>
        </li>
      {/each}
    </ol>

    <SetupCodeBlock
      code={command}
      title={isWindows ? "PowerShell" : "Terminal"}
    />

    <p class="text-sm text-secondary">
      Using GitHub Codespaces? Pick Linux and paste the command into the
      terminal at the bottom of your Codespace.
    </p>
  </div>

  {#if !extension.own}
    <LoginWarning />
  {/if}

  <div class="text-center">
    <Button onclick={onDone}>I'm done</Button>
  </div>
</div>
