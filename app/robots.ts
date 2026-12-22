import type { MetadataRoute } from "next";

export default function robots(): MetadataRoute.Robots {
  return {
    rules: {
      userAgent: "*",
      allow: "/",
      disallow: [
        ...["admin", "api", "portal", "intake", "tutor", "feedback", "tutor-reference", "email-preferences"].flatMap((area) => [`/${area}$`, `/${area}/`]),
      ],
    },
    sitemap: "https://www.myacademictutor.com/sitemap.xml",
  };
}
