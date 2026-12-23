import type { NextConfig } from "next";

const privatePageHeaders = [
  { key: "Cache-Control", value: "private, no-store, max-age=0" },
  { key: "Referrer-Policy", value: "no-referrer" },
  { key: "X-Robots-Tag", value: "noindex, nofollow, noarchive" },
  { key: "X-Frame-Options", value: "DENY" },
];

const nextConfig: NextConfig = {
  reactStrictMode: true,
  async headers() {
    return [
      ...["admin", "tutor", "portal", "intake", "feedback", "tutor-reference", "email-preferences"].map((area) => ({
        source: `/${area}/:path*`, headers: privatePageHeaders,
      })),
      ...["admin", "tutor", "portal", "intake", "cron"].map((area) => ({
        source: `/api/${area}/:path*`,
        headers: [
          { key: "Cache-Control", value: "private, no-store, max-age=0" },
          { key: "Referrer-Policy", value: "no-referrer" },
          { key: "X-Robots-Tag", value: "noindex, nofollow, noarchive" },
        ],
      })),
    ];
  },
};

export default nextConfig;
