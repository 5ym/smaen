import adapter from "@sveltejs/adapter-bun";
import { sveltekit } from "@sveltejs/kit/vite";
import { vitePreprocess } from "@sveltejs/vite-plugin-svelte";
import { defineConfig } from "vite";

export default defineConfig(({ command }) => ({
  plugins: [
    // SvelteKit の設定もここに置く (3 から `svelte.config.*` は読まれない)
    sveltekit({
      preprocess: vitePreprocess(),
      // 出力は `bun ./build` で動かす (bun:sqlite を使うので bun 前提)
      adapter: adapter(),
      // Svelte の警告 (a11y など) が出たらビルドを失敗にする (開発サーバーでは表示だけ)
      onwarn(warning, handler) {
        handler(warning);
        if (command === "build") process.exitCode = 1;
      },
    }),
  ],
  ssr: {
    external: ["bun:sqlite"],
  },
}));
