import { defineConfig } from "cf/config";

export default defineConfig({
  worker: {
    name: "blog",
    compatibilityDate: "2026-09-25",
    domains: ["chensl.me"],
    workersDev: false,
    previewUrls: true,
    assets: { notFoundHandling: "404-page" },
  },
});
