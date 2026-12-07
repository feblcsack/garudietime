import inertia from "@inertiajs/vite";
import { svelte } from "@sveltejs/vite-plugin-svelte";
import tailwindcss from "@tailwindcss/vite";
import { defineConfig } from "vite";
import RubyPlugin from "vite-plugin-ruby";

export default defineConfig(({ command, isSsrBuild }) => ({
  build: {
    sourcemap: isSsrBuild,
  },
  cacheDir: process.env.VITE_CACHE_DIR,
  ssr: {
    // The built SSR bundle must be self-contained. In development, inlining
    // CommonJS packages such as postcss fails with "require is not defined".
    noExternal: command === "build" ? true : undefined,
  },
  server: {
    watch: {
      usePolling: false, // uses a sh*tton of CPU
    },
  },
  plugins: [
    inertia({
      ssr: "ssr/ssr.ts",
    }),
    svelte(),
    tailwindcss(),
    RubyPlugin(),
  ],
}));
