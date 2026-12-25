import type { NextConfig } from "next";

// MAT A02.5: deliberately narrow CSP; script/worker/WASM policies need browser testing.
const baselineHeaders = [
  { key: "X-Content-Type-Options", value: "nosniff" },
  { key: "Referrer-Policy", value: "strict-origin-when-cross-origin" },
  { key: "X-Frame-Options", value: "DENY" },
  { key: "Content-Security-Policy", value: "frame-ancestors 'none'" },
];

const privatePageHeaders = [
  { key: "Cache-Control", value: "private, no-store, max-age=0" },
  { key: "Referrer-Policy", value: "no-referrer" },
  { key: "X-Robots-Tag", value: "noindex, nofollow, noarchive" },
  { key: "X-Frame-Options", value: "DENY" },
];

const nextConfig: NextConfig = {
  reactStrictMode: true,
  // MAT A03.1: redirect only the retired public entry points.
  async redirects() {
    return [
      { source: "/learning", destination: "/courses", permanent: true },
      { source: "/learning-hub", destination: "/learn", permanent: true },
    ];
  },
  async headers() {
    return [
      { source: "/:path*", headers: baselineHeaders },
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
