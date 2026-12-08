<script lang="ts">
  import { Link } from "@inertiajs/svelte";
  import { staticPages } from "../../../api";
  import Garudie from "../../../components/ui/Garudie.svelte";
</script>

<section class="w-full px-6 py-12">
  <div
    class="gt-panel gt-panel-accent mx-auto flex max-w-[960px] flex-wrap items-center gap-4 p-6"
  >
    <Garudie pose="celebrate" class="w-20" />
    <div class="min-w-0 flex-1">
      <h2 class="text-xl font-semibold">Set up before the hackathon starts</h2>
      <p class="mt-1 text-sm text-secondary">
        Only time recorded by a connected editor is counted
      </p>
    </div>
    <Link
      href={staticPages.signin.path()}
      class="rounded-lg bg-primary px-5 py-2.5 font-semibold text-on-primary transition-opacity hover:opacity-90"
    >
      Create your account
    </Link>
  </div>
</section>
