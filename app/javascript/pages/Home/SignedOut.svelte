<script module lang="ts">
  import MarketingLayout from "../../layouts/MarketingLayout.svelte";
  export const layout = MarketingLayout;
</script>

<script lang="ts">
  import { Link } from "@inertiajs/svelte";
  import { staticPages } from "../../api";
  import MacBook from "../../components/ui/MacBook.svelte";
  import MarketingHeader from "../../components/MarketingHeader.svelte";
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

  const stats = $derived(
    [
      usersTracked > 0 && `${formatNumber(usersTracked)} hackers`,
      hoursTracked > 0 && `${formatNumber(hoursTracked)} hours tracked`,
    ]
      .filter(Boolean)
      .join(" · "),
  );

  const HIGHLIGHTS = [
    "Automatic tracking",
    "Project breakdown",
    "Leaderboards",
    "Daily goals",
    "WakaTime import",
    "Open source",
  ];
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

  <section class="px-6 pt-28 sm:pt-32">
    <div class="mx-auto flex max-w-3xl flex-col items-center text-center">
      <h1
        class="text-4xl leading-[1.08] font-semibold tracking-[-0.02em] text-balance md:text-[3.5rem]"
      >
        Your hackathon coding time, tracked automatically
      </h1>
      <p class="mt-4 max-w-[46ch] text-pretty text-secondary md:text-lg">
        GarudieTime shows how long you spent building at Garuda Hacks, by
        project and language
      </p>
      <div class="mt-6 flex flex-wrap justify-center gap-2">
        <Link
          href={staticPages.signin.path()}
          class="rounded-lg bg-primary px-5 py-2.5 font-semibold text-on-primary transition-opacity hover:opacity-90"
        >
          Start tracking
        </Link>
        <a
          href="/docs"
          class="rounded-lg border border-[var(--gt-line)] bg-surface px-5 py-2.5 font-semibold transition-colors hover:border-primary"
        >
          Read the docs
        </a>
      </div>
      {#if stats}
        <p class="mt-4 text-sm text-secondary tabular-nums">{stats}</p>
      {/if}
    </div>

    <div class="relative mx-auto mt-12 max-w-[1040px]">
      <div
        class="absolute inset-x-[8%] top-[-2.5rem] bottom-1/3 -z-10 rounded-t-full bg-gradient-to-b from-surface-200/70 to-transparent"
        aria-hidden="true"
      ></div>
      <MacBook
        src="/images/dashboard-preview.webp"
        alt="The GarudieTime dashboard showing total time, weekly activity and projects"
      />
    </div>

    <ul class="mx-auto mt-10 flex max-w-[960px] flex-wrap justify-center gap-2">
      {#each HIGHLIGHTS as highlight (highlight)}
        <li
          class="rounded-lg border border-[var(--gt-line)] bg-surface px-3 py-1.5 text-sm font-medium"
        >
          {highlight}
        </li>
      {/each}
    </ul>
  </section>

  <FeaturesGrid />
  <HowItWorks />
  <EditorGrid />
  <FAQSection />
  <CTASection />

  <MarketingFooter />
</div>
