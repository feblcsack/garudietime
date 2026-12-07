<script module lang="ts">
  export const layout = false;
</script>

<script lang="ts">
  import Garudie from "../../components/ui/Garudie.svelte";
  import { Link } from "@inertiajs/svelte";
  import Button from "../../components/Button.svelte";
  import { staticPages } from "../../api";

  let {
    status_code,
    title,
    message,
    sentry_event_id,
  }: {
    status_code: number;
    title: string;
    message: string;
    sentry_event_id: string | null;
  } = $props();
</script>

<svelte:head>
  <title>{title} | GarudieTime</title>
  <meta name="robots" content="noindex, nofollow" />
</svelte:head>

<div
  class="flex min-h-screen w-full items-center justify-center bg-surface mx-auto"
>
  <div
    class="flex max-w-3xl flex-col items-center justify-center p-8 text-center"
  >
    <Garudie pose="sorry" class="mb-4 w-40" />
    <div class="mb-6">
      <div class="mb-2 text-8xl font-bold text-primary">{status_code}</div>
      <h1 class="mb-4 text-3xl font-bold text-surface-content">{title}</h1>
    </div>
    <div class="gt-panel mb-6 p-6">
      <p class="text-lg text-muted">{message}</p>
    </div>
    <div class="flex flex-col gap-4 sm:flex-row">
      <Link
        href={staticPages.index.path()}
        class="rounded-lg bg-primary px-6 py-3 font-medium text-on-primary transition-colors hover:bg-primary/75"
        >Go Home</Link
      >
      <Button
        type="button"
        variant="dark"
        class="px-6 py-3"
        onclick={() => history.back()}>Go Back</Button
      >
    </div>
    <p class="mt-8 text-sm text-muted">
      If this problem persists, contact the Garuda Hacks organising team.
    </p>
    {#if sentry_event_id}
      <div class="mt-4 rounded-lg border border-dark bg-darkless p-3">
        <p class="text-xs text-muted">
          Error ID: <code class="select-all text-primary"
            >{sentry_event_id}</code
          >
        </p>
      </div>
    {/if}
  </div>
</div>
