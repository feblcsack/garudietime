<script lang="ts">
  import Button from "../../../components/Button.svelte";
  import { users } from "../../../api";
</script>

<div
  class="gt-panel gt-panel-accent mb-6 flex flex-col gap-3 p-5 text-left md:flex-row md:items-center md:justify-between"
>
  <p class="m-0 text-base font-medium text-surface-content">
    Finish setup once and we&apos;ll start tracking your coding time
    automatically.
  </p>
  <Button href={users.setup.path()} size="lg" class="w-full shrink-0 md:w-auto">
    Let&apos;s setup GarudieTime! Click me :D
  </Button>
</div>
