<script lang="ts">
  import { Link } from "@inertiajs/svelte";
  import Button from "../../components/Button.svelte";
  import UserSummary from "./UserSummary.svelte";
  import type { LayoutNav, NavLink } from "../../types";
  import { staticPages } from "../../api";
  import {
    ArrowRightOnRectangle,
    BookOpen,
    ChartBarSquare,
    Cog6Tooth,
    FolderOpen,
    Home,
    Icon,
    Key,
    PuzzlePiece,
    ShieldCheck,
    type IconSource,
    Bars3,
  } from "svelte-hero-icons";

  let {
    nav,
    navOpen,
    onToggle,
    onClose,
    onLogout,
  }: {
    nav: LayoutNav;
    navOpen: boolean;
    onToggle: () => void;
    onClose: () => void;
    onLogout: () => void;
  } = $props();

  const loginPath = staticPages.signin.path();
  const homePath = staticPages.index.path();
  const isBrowser = typeof window !== "undefined";

  const handleNavLinkClick = () => {
    if (isBrowser && window.innerWidth <= 1024) onClose();
  };

  const icons: Record<string, IconSource> = {
    Home,
    Leaderboards: ChartBarSquare,
    Projects: FolderOpen,
    Docs: BookOpen,
    Extensions: PuzzlePiece,
    Settings: Cog6Tooth,
    "My OAuth Apps": Key,
    Logout: ArrowRightOnRectangle,
  };

  const linkCls = (active?: boolean, tool = "") =>
    `group flex min-h-10 w-full items-center gap-3 rounded-md border px-3 py-2 text-sm transition-[background-color,border-color,color,transform] duration-150 ease-out active:scale-[0.97] ${active ? "nav-link-active border-[#c4a9ff]/60 bg-primary text-on-primary font-bold" : "border-transparent text-surface-content/85 hover:border-surface-200 hover:bg-surface-100 hover:text-surface-content"}${tool ? ` ${tool}` : ""}`;

  const cacheFor = (link: NavLink): string | [string, string] =>
    link.label === "Docs" || link.label === "Extensions"
      ? "10m"
      : ["0s", "30s"];

  const adminSections = $derived([
    { links: nav.dev_links, tool: "dev-tool" },
    { links: nav.admin_links, tool: "admin-tool" },
    { links: nav.viewer_links, tool: "viewer-tool" },
    { links: nav.superadmin_links, tool: "superadmin-tool" },
    { links: nav.ultraadmin_links || [], tool: "ultraadmin-tool" },
  ]);
  const hasAdminLinks = $derived(adminSections.some((s) => s.links.length > 0));
</script>

{#snippet badge(link: NavLink)}
  {#if link.badge}
    <span
      class={`ml-2 rounded-full px-1.5 py-0.5 text-xs font-medium tabular-nums ${link.active ? "bg-on-primary/20 text-on-primary" : "bg-primary text-on-primary"}`}
      >{link.badge}</span
    >
  {/if}
{/snippet}

{#snippet label(link: NavLink)}
  <Icon
    src={icons[link.label] ?? ShieldCheck}
    size="18"
    solid={link.active}
    class="shrink-0"
    aria-hidden="true"
  />
  <span class="min-w-0 flex-1 truncate">{link.label}</span>
{/snippet}

{#snippet item(link: NavLink, tool = "")}
  {#if link.action === "logout"}
    <Button
      type="button"
      unstyled
      onclick={onLogout}
      class={`${linkCls(false)} cursor-pointer w-full text-left`}
      >{@render label({ label: "Logout" } as NavLink)}</Button
    >
  {:else if link.inertia}
    <Link
      href={link.href || "#"}
      prefetch
      cacheFor={cacheFor(link)}
      onclick={handleNavLinkClick}
      class={linkCls(link.active, link.tool || tool)}
      >{@render label(link)}{@render badge(link)}</Link
    >
  {:else}
    <a
      href={link.href || "#"}
      onclick={handleNavLinkClick}
      class={linkCls(link.active, link.tool || tool)}
    >
      {@render label(link)}{@render badge(link)}
    </a>
  {/if}
{/snippet}

<Button
  type="button"
  unstyled
  class="mobile-nav-button"
  aria-label="Toggle navigation menu"
  aria-expanded={navOpen}
  onclick={onToggle}
>
  <Icon src={Bars3} size="24" aria-hidden="true" />
</Button>
<Button
  type="button"
  unstyled
  class={`nav-overlay ${navOpen ? "open" : ""}`}
  onclick={onClose}
  aria-label="Close navigation menu"
></Button>

<aside
  class="flex min-h-screen w-52 flex-col overflow-y-auto bg-dark px-3 py-4 text-surface-content lg:block"
  data-nav-target="nav"
  class:open={navOpen}
>
  <div class="no-scrollbar flex min-h-full flex-col gap-4">
    <Link
      href={homePath}
      onclick={handleNavLinkClick}
      class="flex items-center gap-2.5 border-b border-surface-200 px-1 pb-4"
    >
      <img src="/images/new-icon-rounded.png" alt="" class="h-9 w-9" />
      <span class="min-w-0 leading-tight">
        <span class="block text-base font-extrabold tracking-tight"
          >GarudieTime</span
        >
        <span class="block text-[11px] text-muted">by Garuda Hacks</span>
      </span>
    </Link>

    {#if !nav.user_present}
      <a
        href={loginPath}
        class="block rounded-md bg-primary px-4 py-2 text-center font-semibold text-on-primary"
        >Login</a
      >
    {/if}

    <nav class="space-y-1">
      {#each nav.links as link}{@render item(link)}{/each}

      {#if hasAdminLinks}
        <p class="gt-eyebrow px-3 pb-1 pt-4">Admin</p>
        <div class="space-y-1">
          {#each adminSections as { links, tool }}
            {#each links as link}{@render item(link, tool)}{/each}
          {/each}
        </div>
      {/if}
    </nav>

    {#if nav.user_present && nav.current_user}
      <div
        class="mt-auto flex flex-col items-center gap-2 rounded-md border border-surface-200 bg-surface-100 px-2 py-3"
      >
        <UserSummary user={nav.current_user} />
      </div>
    {/if}
  </div>
</aside>
