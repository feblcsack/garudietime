<script lang="ts">
  import Section from "./Section.svelte";

  const editors = [
    { name: "VS Code", slug: "vs-code" },
    { name: "JetBrains", slug: "intellij-idea" },
    { name: "Vim", slug: "vim" },
    { name: "Neovim", slug: "neovim" },
    { name: "Sublime", slug: "sublime-text" },
    { name: "Cursor", slug: "cursor" },
    { name: "Zed", slug: "zed" },
    { name: "Terminal", slug: "terminal" },
    { name: "Figma", slug: "figma" },
    { name: "Godot", slug: "godot" },
  ];
</script>

<!-- Logo loop (reactbits.dev). The second copy only closes the loop. -->
<Section
  id="integrations"
  eyebrow="Integrations"
  title="Works where you work"
  description="GarudieTime uses the open source WakaTime plugin ecosystem. If your editor has a plugin, it works here."
>
  <div
    class="gt-loop overflow-hidden [mask-image:linear-gradient(90deg,transparent,#000_10%,#000_90%,transparent)] motion-reduce:[mask-image:none]"
  >
    <div
      class="gt-loop-track flex w-max motion-reduce:w-auto motion-reduce:flex-wrap motion-reduce:justify-center"
    >
      {#each [false, true] as duplicate}
        {#each editors as { name, slug }}
          <a
            href={`/docs/editors/${slug}`}
            class="w-32 shrink-0 px-2 py-2 {duplicate
              ? 'motion-reduce:hidden'
              : ''}"
            aria-hidden={duplicate ? "true" : undefined}
            tabindex={duplicate ? -1 : undefined}
          >
            <span class="gt-panel flex flex-col items-center gap-3 py-5">
              <img
                src={`/images/editor-icons/${slug}-128.png`}
                alt=""
                class="h-9 w-9 object-contain"
              />
              <span class="text-xs font-semibold text-secondary">{name}</span>
            </span>
          </a>
        {/each}
      {/each}
    </div>
  </div>
  <p class="mt-8 text-center">
    <a
      href="/docs#editor-guides"
      class="text-sm font-semibold text-primary underline underline-offset-4"
      >See every editor guide</a
    >
  </p>
</Section>
