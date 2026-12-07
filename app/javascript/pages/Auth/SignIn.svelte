<script module lang="ts">
  import MarketingLayout from "../../layouts/MarketingLayout.svelte";
  export const layout = MarketingLayout;
</script>

<script lang="ts">
  import { Link } from "@inertiajs/svelte";
  import AuthForm from "../Home/signedOut/AuthForm.svelte";
  import Garudie from "../../components/ui/Garudie.svelte";

  let {
    sign_in_email,
    show_dev_tool,
    dev_magic_link,
    csrf_token,
    continue_param,
    page_title,
  }: {
    sign_in_email: boolean;
    show_dev_tool: boolean;
    dev_magic_link?: string | null;
    csrf_token: string;
    continue_param?: string | null;
    page_title: string;
  } = $props();
</script>

<svelte:head>
  <title>{page_title}</title>
</svelte:head>

<div class="flex min-h-dvh w-full items-center justify-center px-4 py-8">
  <div
    class="gt-panel grid w-full max-w-4xl overflow-hidden lg:grid-cols-[1fr_1.1fr]"
  >
    <div
      class="gt-hero m-3 hidden flex-col items-center justify-center gap-5 p-8 text-center lg:flex"
    >
      <Garudie pose="laptop" class="w-48" />
      <p class="gt-eyebrow">Garuda Hacks</p>
      <p class="gt-display text-3xl leading-tight">
        Every hour you build, counted.
      </p>
    </div>

    <div class="flex flex-col items-center justify-center p-8 sm:p-12">
      <Link href="/" class="mb-2 inline-flex items-center gap-3">
        <img
          src="/images/new-icon-rounded.png"
          class="h-11 w-11 rounded-lg"
          alt=""
        />
        <span class="text-2xl font-extrabold tracking-tight">GarudieTime</span>
      </Link>
      <h1 class="mb-8 text-sm text-secondary">
        Sign in to see your coding time
      </h1>

      <AuthForm
        {sign_in_email}
        {show_dev_tool}
        {dev_magic_link}
        {csrf_token}
        redirect_to="signin"
        {continue_param}
      />

      <Link
        href="/"
        class="mt-5 text-sm text-secondary transition-colors hover:text-primary"
      >
        ← Back to home
      </Link>
    </div>
  </div>
</div>
