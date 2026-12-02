import type { Metadata } from "next";
import Link from "next/link";

import {
  academicLevels,
} from "@/lib/tutoring-data";

const siteUrl =
  process.env.NEXT_PUBLIC_SITE_URL?.replace(/\/$/, "") ||
  "https://www.myacademictutor.com";

export const metadata: Metadata = {
  title:
    "Online Tutoring by Academic Level",

  description:
    "Explore academic levels through structured courses, free learning resources and personalised tutoring, from school-level foundations to university, postgraduate and professional study.",

  alternates: {
    canonical:
      `${siteUrl}/levels`,
  },

  openGraph: {
    type: "website",
    url:
      `${siteUrl}/levels`,
    siteName:
      "My Academic Tutor",
    title:
      "Online Tutoring by Academic Level",
    description:
      "One-to-one online tutoring for learners aged 18+, from school-level foundations and adult resits through university, Master's and PhD-level study.",
  },
};

export default function Page() {
  return (
    <>
      <section className="page-hero compact-hero">
        <div className="shell narrow">
          <div className="eyebrow">
            ACADEMIC LEVELS
          </div>

          <h1>
            Learning that matches the academic level you are actually studying.
          </h1>

          <p className="page-lead">
            Different academic stages need different kinds of explanation,
            practice and support. Choose your level to explore relevant subjects,
            structured courses where available, free learning resources and
            personalised tutoring. Live one-to-one tutoring enquiries are
            currently for learners aged 18+.
          </p>

          <div className="button-row">
            <Link
              href="/courses"
              className="button button-primary button-large"
            >
              Explore courses
            </Link>

            <Link
              href="/find-a-tutor"
              className="button button-secondary button-large"
            >
              Request tutoring
            </Link>
          </div>
        </div>
      </section>

      <section className="section">
        <div className="shell level-grid">
          {academicLevels.map(
            (level) => (
              <Link
                key={level.slug}
                href={`/levels/${level.slug}`}
                className="card level-card"
              >
                <h2>
                  {level.name}
                </h2>

                <p>
                  {level.short}
                </p>

                <div className="tag-row">
                  {level.focus.map(
                    (focus) => (
                      <span
                        className="tag"
                        key={focus}
                      >
                        {focus}
                      </span>
                    )
                  )}
                </div>

                <span className="text-link">
                  Explore {level.name} learning
                </span>
              </Link>
            )
          )}
        </div>
      </section>
    </>
  );
}
