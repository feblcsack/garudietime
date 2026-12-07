<script lang="ts">
  import Button from "../../../components/Button.svelte";
  import { sessions } from "../../../api";

  let {
    sign_in_email,
    show_dev_tool,
    dev_magic_link,
    csrf_token,
    redirect_to,
    continue_param,
  }: {
    sign_in_email: boolean;
    show_dev_tool: boolean;
    dev_magic_link?: string | null;
    csrf_token: string;
    redirect_to?: string;
    continue_param?: string | null;
  } = $props();

  const query = $derived(
    continue_param ? { query: { continue: continue_param } } : undefined,
  );
  const githubAuthPath = $derived(
    query ? sessions.githubNew.path(query) : sessions.githubNew.path(),
  );
  const googleAuthPath = $derived(
    query ? sessions.googleNew.path(query) : sessions.googleNew.path(),
  );
  const emailAuthPath = sessions.email.path();

  let signingInWith: "github" | "google" | null = $state(null);

  const providerClass =
    "w-full gap-3 rounded-xl px-6 py-3.5 text-base font-semibold";
</script>

{#snippet spinner()}
  <svg class="h-5 w-5 animate-spin" viewBox="0 0 24 24" fill="none">
    <circle
      class="opacity-25"
      cx="12"
      cy="12"
      r="10"
      stroke="currentColor"
      stroke-width="4"
    ></circle>
    <path
      class="opacity-75"
      fill="currentColor"
      d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
    ></path>
  </svg>
{/snippet}

<div class="w-full max-w-md space-y-4">
  {#if sign_in_email}
    <div class="gt-panel p-8 text-center space-y-2">
      <p class="text-surface-content font-medium">Check your email!</p>
      <p class="text-secondary text-sm">
        We sent you a sign-in link. Check your spam if you can't see it!
      </p>
      {#if show_dev_tool && dev_magic_link}
        <a
          href={dev_magic_link}
          class="text-xs text-secondary underline hover:text-surface-content"
        >
          Dev: Open Link
        </a>
      {/if}
    </div>
  {:else}
    <Button
      href={githubAuthPath}
      native
      size="lg"
      class={providerClass}
      onclick={() => (signingInWith = "github")}
    >
      {#if signingInWith === "github"}
        {@render spinner()}
      {:else}
        <svg
          class="h-5 w-5"
          viewBox="0 0 24 24"
          fill="currentColor"
          aria-hidden="true"
        >
          <path
            d="M12 .5C5.65.5.5 5.65.5 12a11.5 11.5 0 0 0 7.86 10.92c.58.1.79-.25.79-.56v-2c-3.2.7-3.87-1.37-3.87-1.37-.53-1.33-1.28-1.69-1.28-1.69-1.05-.72.08-.7.08-.7 1.16.08 1.77 1.19 1.77 1.19 1.03 1.77 2.7 1.26 3.36.96.1-.75.4-1.26.73-1.55-2.55-.29-5.24-1.28-5.24-5.69 0-1.26.45-2.29 1.19-3.1-.12-.29-.52-1.46.11-3.05 0 0 .97-.31 3.17 1.18a11 11 0 0 1 5.77 0c2.2-1.49 3.17-1.18 3.17-1.18.63 1.59.23 2.76.11 3.05.74.81 1.19 1.84 1.19 3.1 0 4.42-2.7 5.4-5.26 5.68.41.36.78 1.06.78 2.14v3.17c0 .31.21.67.8.56A11.5 11.5 0 0 0 23.5 12C23.5 5.65 18.35.5 12 .5Z"
          />
        </svg>
      {/if}
      <span>Continue with GitHub</span>
    </Button>

    <Button
      href={googleAuthPath}
      native
      size="lg"
      variant="surface"
      class={providerClass}
      onclick={() => (signingInWith = "google")}
    >
      {#if signingInWith === "google"}
        {@render spinner()}
      {:else}
        <svg class="h-5 w-5" viewBox="0 0 24 24" aria-hidden="true">
          <path
            fill="#4285F4"
            d="M23.52 12.27c0-.85-.08-1.67-.22-2.45H12v4.64h6.46a5.52 5.52 0 0 1-2.4 3.62v3h3.88c2.27-2.09 3.58-5.17 3.58-8.81Z"
          />
          <path
            fill="#34A853"
            d="M12 24c3.24 0 5.96-1.07 7.94-2.91l-3.88-3a7.2 7.2 0 0 1-10.72-3.78H1.34v3.1A12 12 0 0 0 12 24Z"
          />
          <path
            fill="#FBBC05"
            d="M5.34 14.31a7.2 7.2 0 0 1 0-4.62v-3.1H1.34a12 12 0 0 0 0 10.82l4-3.1Z"
          />
          <path
            fill="#EA4335"
            d="M12 4.75c1.76 0 3.34.6 4.59 1.8l3.44-3.44A11.53 11.53 0 0 0 12 0 12 12 0 0 0 1.34 6.59l4 3.1A7.15 7.15 0 0 1 12 4.75Z"
          />
        </svg>
      {/if}
      <span>Continue with Google</span>
    </Button>

    <div class="flex items-center gap-3 py-2 text-xs text-muted">
      <span class="h-px flex-1 bg-surface-200"></span>
      or get a link by email
      <span class="h-px flex-1 bg-surface-200"></span>
    </div>

    <form method="post" action={emailAuthPath}>
      <input type="hidden" name="authenticity_token" value={csrf_token} />
      {#if redirect_to}
        <input type="hidden" name="redirect_to" value={redirect_to} />
      {/if}
      {#if continue_param}
        <input type="hidden" name="continue" value={continue_param} />
      {/if}
      <div class="flex gap-2">
        <input
          type="email"
          name="email"
          placeholder="you@email.com"
          required
          class="flex-1 bg-surface text-surface-content placeholder-muted rounded-xl py-3.5 px-4 focus:outline-none focus:ring-2 focus:ring-primary/50 transition-all border border-surface-200 focus:border-primary text-sm"
        />
        <Button
          type="submit"
          variant="outlinePrimary"
          class="rounded-xl px-5 py-3.5"
        >
          Send link
        </Button>
      </div>
    </form>
  {/if}
</div>
