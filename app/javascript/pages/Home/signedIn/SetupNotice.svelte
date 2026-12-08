<script lang="ts">
  import Button from "../../../components/Button.svelte";
  import { users } from "../../../api";
</script>

<div
  class="gt-panel gt-panel-accent mb-3 flex flex-wrap items-center justify-between gap-3 px-4 py-3 text-sm"
>
  <p class="m-0 text-surface-content">
    Set up your editor once and your coding time is tracked automatically
  </p>
  <Button href={users.setup.path()} size="sm" class="shrink-0">
    Set up editor
  </Button>
</div>
