<script lang="ts">
  import Button from "../../../components/Button.svelte";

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

<div class="gt-panel overflow-hidden text-left">
  <div
    class="flex items-center justify-between gap-3 border-b border-[var(--gt-line)] py-1.5 pr-1.5 pl-4"
  >
    <span class="gt-label">{title}</span>
    <Button type="button" variant="surface" size="xs" onclick={copy}>
      {copied ? "Copied" : "Copy"}
    </Button>
  </div>
  <pre
    class="overflow-x-auto px-4 py-3 text-xs leading-5 break-all whitespace-pre-wrap text-surface-content"><code
      >{code}</code
    ></pre>
</div>
