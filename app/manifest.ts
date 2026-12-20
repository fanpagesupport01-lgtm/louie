import type { MetadataRoute } from "next";
import { getSiteSettings } from "@/lib/site-settings";

export const dynamic = "force-dynamic";

export default async function manifest(): Promise<MetadataRoute.Manifest> {
  const settings = await getSiteSettings();
  return {
    id: "/",
    name: `${settings.artist_name} | ${settings.site_name}`,
    short_name: settings.artist_name,
    description: settings.seo_description,
    start_url: "/",
    scope: "/",
    display: "standalone",
    background_color: settings.theme_color,
    theme_color: settings.theme_color,
    categories: ["music", "entertainment", "lifestyle"],
    icons: settings.favicon_url
      ? [{
          src: settings.favicon_url,
          type: "image/png",
          purpose: "any",
        }]
      : [],
  };
}
