<script lang="ts">
  import TerminalWindow from "../../../components/ui/TerminalWindow.svelte";

  interface Props {
    code: string;
    title: string;
  }

  let { code, title }: Props = $props();

  let copied = $state(false);
  let timer: ReturnType<typeof setTimeout>;

  async function copy() {
    await navigator.clipboard.writeText(code);
    copied = true;
    clearTimeout(timer);
    timer = setTimeout(() => (copied = false), 2000);
  }
</script>

<TerminalWindow {title}>
  {#snippet actions()}
    <button
      type="button"
      onclick={copy}
      class="cursor-pointer rounded border border-[#2a2140] px-2.5 py-1 font-mono text-xs text-[#d8cef0] hover:border-[#c4a9ff]"
    >
      {copied ? "Copied!" : "Copy"}
    </button>
  {/snippet}
  <pre class="text-sm break-all whitespace-pre-wrap text-[#7cf5e9]"><code
      >{code}</code
    ></pre>
</TerminalWindow>
