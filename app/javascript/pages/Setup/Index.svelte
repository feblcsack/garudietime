<script lang="ts">
  import { page, router } from "@inertiajs/svelte";
  import { untrack } from "svelte";
  import { Icon, ArrowLeft } from "svelte-hero-icons";
  import TwoChoiceLayout from "./components/TwoChoiceLayout.svelte";
  import TwoChoiceCard from "./components/TwoChoiceCard.svelte";
  import LinkScreen from "./LinkScreen.svelte";
  import VsCodeSteps from "./VsCodeSteps.svelte";
  import TerminalCommand from "./TerminalCommand.svelte";
  import Finish from "./Finish.svelte";
  import { popIn } from "./transitions";
  import type { VscodeExtension } from "../../types";

  type Step =
    | "welcome"
    | "install-programs"
    | "codespaces-link"
    | "vscode-steps"
    | "vscode-download"
    | "terminal-choice"
    | "terminal-command"
    | "finish";

  const STEPS = new Set<Step>([
    "welcome",
    "install-programs",
    "codespaces-link",
    "vscode-steps",
    "vscode-download",
    "terminal-choice",
    "terminal-command",
    "finish",
  ]);

  interface Props {
    vscode_extension: VscodeExtension;
    current_user_api_key: string;
    api_url: string;
    setup_os: string;
    skip_setup_flow: boolean;
    return_url?: string;
    return_button_text: string;
  }

  let {
    vscode_extension,
    current_user_api_key,
    api_url,
    setup_os,
    skip_setup_flow,
    return_url,
    return_button_text,
  }: Props = $props();

  const initialStep: Step = untrack(() =>
    skip_setup_flow ? "finish" : "welcome",
  );

  function stepFromUrl(url: string): Step {
    const query = url.split("?")[1] ?? "";
    const value = new URLSearchParams(query).get("step") as Step | null;
    return value && STEPS.has(value) ? value : initialStep;
  }

  const step = $derived(stepFromUrl(page.url));

  function goToStep(next: Step) {
    const url = next === initialStep ? "/setup" : `/setup?step=${next}`;
    router.push({ url, preserveState: true, preserveScroll: true });
  }
</script>

<svelte:head>
  <title>Set up your editor | GarudieTime</title>
</svelte:head>

{#if step !== initialStep}
  <button
    type="button"
    onclick={() => window.history.back()}
    class="fixed top-4 left-4 z-10 flex items-center gap-1.5 rounded-lg px-3 py-2 text-sm font-medium text-secondary transition-colors hover:text-surface-content sm:top-6 sm:left-6"
  >
    <Icon src={ArrowLeft} size="18" />
    Back
  </button>
{/if}

<div class="mx-auto max-w-3xl py-6 sm:py-10">
  {#key step}
    <div in:popIn>
      {#if step === "welcome"}
        <TwoChoiceLayout
          pose="laptop"
          title="Welcome to GarudieTime"
          subtitle="GarudieTime tracks the time you spend working on your Garuda Hacks projects."
          question="To get started, do you have a code editor (like VSCode) installed?"
        >
          <TwoChoiceCard
            label="Yes, I have an editor installed"
            sublabel="(we'll help you install the plugin for your editor(s))"
            onclick={() => goToStep("terminal-choice")}
          />
          <TwoChoiceCard
            label="No, I don't have an editor installed"
            sublabel={'or: "what\'s a code editor?"'}
            onclick={() => goToStep("install-programs")}
          />
        </TwoChoiceLayout>
      {:else if step === "install-programs"}
        <TwoChoiceLayout
          pose="celebrate"
          title="No problem"
          subtitle="We'll help you get set up with a code editor, so you can get started on your project."
          question="Are you able to install programs on your computer?"
        >
          <TwoChoiceCard
            label="Yes, I can download programs"
            sublabel="We'll help you install VSCode to your device."
            onclick={() => goToStep("vscode-download")}
          />
          <TwoChoiceCard
            label="No, I can't download programs"
            sublabel="We'll help you set up GitHub Codespaces, a free online code editor."
            onclick={() => goToStep("codespaces-link")}
          />
        </TwoChoiceLayout>
      {:else if step === "codespaces-link"}
        <LinkScreen
          pose="rocket"
          title="Codespaces setup"
          subtitle="We suggest using GitHub Codespaces, a free online code editor, to get started."
          lead="To use Codespaces, head here:"
          url="https://github.com/codespaces"
          urlLabel="github.com/codespaces"
          helpText="New to Codespaces?"
          helpUrl="https://github.blog/developer-skills/github/a-beginners-guide-to-learning-to-code-with-github-codespaces/"
          helpLabel="Read GitHub's beginner's guide"
          onDone={() => goToStep("vscode-steps")}
        />
      {:else if step === "vscode-steps"}
        <VsCodeSteps
          extension={vscode_extension}
          apiKey={current_user_api_key}
          apiUrl={api_url}
          onDone={() => goToStep("terminal-command")}
          onConnected={() => goToStep("finish")}
        />
      {:else if step === "vscode-download"}
        <LinkScreen
          pose="debugging"
          title="VSCode setup"
          subtitle="Let's install Microsoft VSCode on your computer. It's our suggested code editor for building at Garuda Hacks."
          lead="To download VSCode, go to this URL and select your system type:"
          url="https://code.visualstudio.com/download"
          urlLabel="code.visualstudio.com/download"
          onDone={() => goToStep("vscode-steps")}
        />
      {:else if step === "terminal-choice"}
        <TwoChoiceLayout
          pose="laptop"
          title="Connect your editor"
          subtitle="Pick how you want to set up GarudieTime."
          question={vscode_extension.own
            ? "Run one command for every editor, or add the extension to VS Code?"
            : "Are you comfortable with pasting a setup script in your terminal, or would you like to manually install each extension?"}
        >
          <TwoChoiceCard
            label="Terminal (automatic)"
            sublabel="Supports VSCode and its forks, Zed, JetBrains IDEs, Xcode, and more"
            onclick={() => goToStep("terminal-command")}
          />
          {#if vscode_extension.own}
            <TwoChoiceCard
              label="VS Code extension"
              sublabel="Install it from the marketplace and connect with one click"
              onclick={() => goToStep("vscode-steps")}
            />
          {:else}
            <TwoChoiceCard
              label="No terminal (manual setup)"
              sublabel="Follow the editor guides in our docs"
              onclick={() => window.location.assign("/docs")}
            />
          {/if}
        </TwoChoiceLayout>
      {:else if step === "terminal-command"}
        <TerminalCommand
          extension={vscode_extension}
          apiKey={current_user_api_key}
          apiUrl={api_url}
          setupOs={setup_os}
          onDone={() => goToStep("finish")}
        />
      {:else if step === "finish"}
        <Finish
          returnUrl={return_url}
          returnButtonText={return_button_text}
          hardware={skip_setup_flow}
        />
      {/if}
    </div>
  {/key}
</div>
