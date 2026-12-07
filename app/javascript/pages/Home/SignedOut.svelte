<script module lang="ts">
  import MarketingLayout from "../../layouts/MarketingLayout.svelte";
  export const layout = MarketingLayout;
</script>

<script lang="ts">
  import { Link } from "@inertiajs/svelte";
  import { staticPages } from "../../api";
  import RollingNumber from "../../components/motion/RollingNumber.svelte";
  import MarketingHeader from "../../components/MarketingHeader.svelte";
  import BlurText from "../../components/ui/BlurText.svelte";
  import Garudie from "../../components/ui/Garudie.svelte";
  import TerminalWindow from "../../components/ui/TerminalWindow.svelte";
  import { trackSpotlight } from "../../components/ui/spotlight";
  import { onMount } from "svelte";
  import FeaturesGrid from "./signedOut/FeaturesGrid.svelte";
  import EditorGrid from "./signedOut/EditorGrid.svelte";
  import HowItWorks from "./signedOut/HowItWorks.svelte";
  import FAQSection from "./signedOut/FAQSection.svelte";
  import CTASection from "./signedOut/CTASection.svelte";
  import MarketingFooter from "../../components/MarketingFooter.svelte";

  type HomeStats = { seconds_tracked?: number; users_tracked?: number };
  type FlashMessage = { message: string; class_name: string };

  let {
    home_stats,
    flash = [],
    page_title,
  }: {
    sign_in_email: boolean;
    show_dev_tool: boolean;
    dev_magic_link?: string | null;
    csrf_token: string;
    home_stats: HomeStats;
    flash?: FlashMessage[];
    page_title: string;
  } = $props();

  const fmt = new Intl.NumberFormat("en-US");
  const formatNumber = (v: number) => fmt.format(v);
  const hoursTracked = $derived(
    home_stats?.seconds_tracked
      ? Math.floor(home_stats.seconds_tracked / 3600)
      : 0,
  );
  const usersTracked = $derived(home_stats?.users_tracked ?? 0);

  onMount(() => trackSpotlight());

  let flashVisible = $state(false);
  let flashHiding = $state(false);

  $effect(() => {
    if (!flash.length) {
      flashVisible = false;
      flashHiding = false;
      return;
    }
    flashVisible = true;
    flashHiding = false;
    let removeId: ReturnType<typeof setTimeout> | undefined;
    const hideId = setTimeout(() => {
      flashHiding = true;
      removeId = setTimeout(() => {
        flashVisible = false;
        flashHiding = false;
      }, 250);
    }, 6000);
    return () => {
      clearTimeout(hideId);
      if (removeId) clearTimeout(removeId);
    };
  });

  const NAV_LINKS = [
    { href: "#features", label: "Features" },
    { href: "#setup", label: "How it works" },
    { href: "#integrations", label: "Editors" },
    { href: "#faq", label: "FAQ" },
  ];

  const STATS = $derived([
    { value: usersTracked, label: "users" },
    { value: hoursTracked, label: "hours tracked" },
  ]);
</script>

<svelte:head>
  <title>{page_title}</title>
</svelte:head>

<div class="landing-page min-h-screen w-full bg-darker text-surface-content">
  {#if flashVisible && flash.length > 0}
    <div
      class="fixed top-4 left-1/2 transform -translate-x-1/2 z-[60] w-full max-w-md px-4 space-y-2"
    >
      {#each flash as item}
        <div
          class="flash-message shadow-lg flash-message--enter {flashHiding
            ? 'flash-message--leaving'
            : ''} {item.class_name}"
        >
          {item.message}
        </div>
      {/each}
    </div>
  {/if}

  <MarketingHeader navLinks={NAV_LINKS} ctaLabel="Sign in" />

  <section class="px-3 pt-24 pb-16">
    <div class="gt-hero mx-auto max-w-[1100px] px-6 py-14 md:px-12 md:py-20">
      <div class="grid items-center gap-10 lg:grid-cols-[1.1fr_1fr]">
        <div>
          <p class="gt-eyebrow mb-5">Garuda Hacks // coding time tracker</p>
          <h1
            class="gt-display text-4xl leading-[1.08] text-pretty md:text-6xl"
          >
            <BlurText text="Every hour you build, counted." />
          </h1>
          <p class="mt-6 max-w-[52ch] text-lg leading-relaxed opacity-85">
            GarudieTime shows how long you spend building during the hackathon,
            broken down by project and language. It works with your usual
            editor.
          </p>
          <div class="mt-8 flex flex-col gap-3 sm:flex-row">
            <Link
              href={staticPages.signin.path()}
              class="rounded-md bg-primary px-7 py-3.5 text-center font-semibold text-on-primary"
            >
              Start tracking
            </Link>
            <a
              href="/docs"
              class="rounded-md border border-[#c4a9ff]/50 px-7 py-3.5 text-center font-semibold hover:bg-white/10"
            >
              Read the docs
            </a>
          </div>
        </div>
        <div class="relative">
          <Garudie
            pose="rocket"
            class="mx-auto -mb-6 w-40 lg:mr-0 lg:w-48 relative z-10"
          />
          <TerminalWindow title="garudie@hackathon: ~">
            <p class="text-[#7cf5e9]">$ curl -fsSL .../install.sh | bash</p>
            <p>
              <span class="text-[#28c840]">✓</span> API key saved to ~/.wakatime.cfg
            </p>
            <p><span class="text-[#28c840]">✓</span> Editor plugin installed</p>
            <p>
              <span class="text-[#28c840]">✓</span> First heartbeat received
            </p>
            <p class="text-[#8a7faa]">Happy hacking!</p>
          </TerminalWindow>
        </div>
      </div>
    </div>

    {#if hoursTracked > 0 || usersTracked > 0}
      <div class="mx-auto mt-4 flex max-w-[1100px] flex-wrap gap-4">
        {#each STATS as { value, label }}
          {#if value > 0}
            <div class="gt-panel flex-1 px-6 py-5 text-center">
              <span class="block text-3xl font-extrabold text-surface-content"
                ><RollingNumber value={formatNumber(value)} /></span
              >
              <span class="gt-eyebrow">{label}</span>
            </div>
          {/if}
        {/each}
      </div>
    {/if}

    <div class="gt-panel mx-auto mt-4 max-w-[1100px] p-3">
      <img
        src="/images/docs-index.webp"
        alt="The GarudieTime dashboard"
        class="block h-auto w-full rounded"
      />
    </div>
  </section>

  <FeaturesGrid />
  <HowItWorks />
  <EditorGrid />
  <FAQSection />
  <CTASection />

  <MarketingFooter />
</div>
