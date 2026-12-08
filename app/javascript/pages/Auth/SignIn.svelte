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

<div
  class="flex min-h-dvh w-full flex-col items-center justify-center px-4 py-8"
>
  <div class="gt-panel flex w-full max-w-sm flex-col items-center p-6 sm:p-8">
    <Garudie pose="laptop" class="mb-3 w-24" />
    <h1 class="text-xl font-semibold">Sign in to GarudieTime</h1>
    <p class="mt-1 mb-6 text-sm text-secondary">By Garuda Hacks</p>

    <AuthForm
      {sign_in_email}
      {show_dev_tool}
      {dev_magic_link}
      {csrf_token}
      redirect_to="signin"
      {continue_param}
    />
  </div>

  <Link
    href="/"
    class="mt-4 text-sm text-secondary transition-colors hover:text-primary"
  >
    Back to home
  </Link>
</div>
