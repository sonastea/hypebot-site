// @ts-check
import { defineConfig } from "astro/config";
import sitemap from "@astrojs/sitemap";
import icon from "astro-icon";
import tailwindcss from "@tailwindcss/vite";

// https://astro.build/config
export default defineConfig({
  server: { port: 3000, host: true },
  site: "https://hypebot.dev",
  // Production CSP only allows same-origin stylesheets and font files.
  build: { inlineStylesheets: "never" },
  integrations: [
    icon({
      include: {
        bx: ["*"],
      },
    }),
    sitemap(),
  ],
  vite: {
    build: { assetsInlineLimit: 0 },
    plugins: [tailwindcss()],
  },
});
