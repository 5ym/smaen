import adapter from "@sveltejs/adapter-bun";
import { sveltekit } from "@sveltejs/kit/vite";
import { defineConfig } from "vite";

export default defineConfig(({ command }) => ({
  plugins: [
    sveltekit({
      // 画面のファイルも埋め込んだ 1 つの実行ファイル (build/server) にし、使わない API を外す
      adapter: adapter({ buildOptions: { compile: { trim: true } } }),
      // Svelte の警告 (a11y など) でビルドを落とす
      onwarn(warning, handler) {
        handler(warning);
        if (command === "build") process.exitCode = 1;
      },
    }),
  ],
}));
