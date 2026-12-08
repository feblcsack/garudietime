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

<Section
  id="integrations"
  title="Works with your editor"
  description="GarudieTime speaks the same protocol as the open source WakaTime plugins"
>
  <ul class="grid grid-cols-2 gap-2 sm:grid-cols-5">
    {#each editors as { name, slug } (slug)}
      <li>
        <a
          href={`/docs/editors/${slug}`}
          class="gt-panel flex items-center gap-2.5 px-3 py-2.5 text-sm font-medium transition-colors hover:border-primary"
        >
          <img
            src={`/images/editor-icons/${slug}-128.png`}
            alt=""
            class="size-5 object-contain"
          />
          {name}
        </a>
      </li>
    {/each}
  </ul>
  <p class="mt-4">
    <a
      href="/docs#editor-guides"
      class="text-sm font-semibold text-primary underline underline-offset-4"
      >See every editor guide</a
    >
  </p>
</Section>
