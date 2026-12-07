<script lang="ts">
  import { Link } from "@inertiajs/svelte";
  import { staticPages } from "../../../api";
  import Garudie from "../../../components/ui/Garudie.svelte";
</script>

<section class="w-full border-t border-[var(--gt-line)] px-6 py-20">
  <div
    class="gt-hero mx-auto flex max-w-[1100px] flex-col items-center gap-6 px-8 py-14 text-center"
  >
    <Garudie pose="celebrate" class="w-32" />
    <h2 class="gt-display text-3xl md:text-4xl">Ready to build?</h2>
    <p class="max-w-[48ch] text-lg opacity-85">
      Set up your editor before the hackathon starts, so every hour counts.
    </p>
    <Link
      href={staticPages.signin.path()}
      class="rounded-md bg-primary px-8 py-3.5 text-lg font-semibold text-on-primary"
    >
      Create your account
    </Link>
  </div>
</section>
