import type { Metadata } from "next";
import { Manrope, Source_Serif_4 } from "next/font/google";
import "./globals.css";
import "./mat2.css";
import "./mat-quality.css";

import Header from "@/components/Header";
import Footer from "@/components/Footer";
import { coreSubjects } from "@/lib/tutoring-data";


const matSans = Manrope({
  subsets: ["latin"],
  variable: "--mat-font-sans",
  display: "swap",
});

const matSerif = Source_Serif_4({
  subsets: ["latin"],
  variable: "--mat-font-serif",
  display: "swap",
});

const siteUrl =
  process.env.NEXT_PUBLIC_SITE_URL?.replace(/\/$/, "") ||
  "https://www.myacademictutor.com";

export const metadata: Metadata = {
  metadataBase: new URL(siteUrl),

  applicationName: "My Academic Tutor",

  title: {
    default: "My Academic Tutor | Quantitative & Life Sciences",
    template: "%s | My Academic Tutor",
  },

  description:
    "Specialist tutoring and structured learning in statistics, mathematics, data science, biostatistics, bioinformatics and biotechnology for university, postgraduate and research-level adult learners.",

  creator: "My Academic Tutor",
  publisher: "My Academic Tutor",

  category: "education",

  robots: {
    index: true,
    follow: true,

    googleBot: {
      index: true,
      follow: true,
      "max-video-preview": -1,
      "max-image-preview": "large",
      "max-snippet": -1,
    },
  },

  openGraph: {
    type: "website",
    locale: "en_GB",
    siteName: "My Academic Tutor",
    title: "My Academic Tutor | Quantitative & Life Sciences",
    description:
      "Personalised online tutoring for adult learners, designed to build understanding, confidence and independent problem-solving from undergraduate to postgraduate and research-level study.",
  },

  twitter: {
    card: "summary",
    title: "My Academic Tutor | Quantitative & Life Sciences",
    description:
      "One-to-one online tutoring for adult learners from undergraduate to research-level study.",
  },
};

const organisationSchema = {
  "@context": "https://schema.org",
  "@type": "EducationalOrganization",
  "@id": `${siteUrl}/#organisation`,
  name: "My Academic Tutor",
  url: siteUrl,
  logo: `${siteUrl}/logo.png`,
  email: "Contact@myacademictutor.com",
  description:
    "Online learning, educational resources and personalised one-to-one tutoring for university, postgraduate and research-level adult learners.",
  areaServed: "Worldwide",
  knowsAbout: coreSubjects.map((subject) => subject.name),
};

const websiteSchema = {
  "@context": "https://schema.org",
  "@type": "WebSite",
  "@id": `${siteUrl}/#website`,
  url: siteUrl,
  name: "My Academic Tutor",
  publisher: {
    "@id": `${siteUrl}/#organisation`,
  },
};

export default function RootLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  return (
    <html lang="en" className={`${matSans.variable} ${matSerif.variable}`}>
      <body>
        <script
          type="application/ld+json"
          dangerouslySetInnerHTML={{
            __html: JSON.stringify(organisationSchema).replace(
              /</g,
              "\\u003c"
            ),
          }}
        />

        <script
          type="application/ld+json"
          dangerouslySetInnerHTML={{
            __html: JSON.stringify(websiteSchema).replace(
              /</g,
              "\\u003c"
            ),
          }}
        />

        <Header />

        <main id="mat-public-content" tabIndex={-1}>{children}</main>

        <Footer />

      </body>

      {/* Browser analytics intentionally paused: tokenised private routes share this layout. */}
    </html>
  );
}
