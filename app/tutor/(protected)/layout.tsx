import Link from "next/link";
import "./mat-tutor.css";
import { redirect } from "next/navigation";

import TutorSidebarNav from "@/components/TutorSidebarNav";
import { getTutorAccountSession } from "@/lib/tutor-auth";


export const metadata = {
  robots: {
    index: false,
    follow: false,
  },
};

export const dynamic =
  "force-dynamic";

export default async function TutorProtectedLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  const session =
    await getTutorAccountSession();

  if (!session) {
    redirect(
      "/tutor/login?unauthorized=1",
    );
  }

  /*
   * Pending tutors may authenticate, but they do not
   * enter the teaching workspace until MAT activates them.
   */
  if (
    session.tutor.status !==
    "active"
  ) {
    redirect(
      "/tutor/onboarding",
    );
  }

  return (
    <div className="tutor-app mat-tutor-lms">
      <a className="mat-tutor-skip" href="#mat-tutor-content">Skip to teaching workspace</a>
      <aside className="tutor-sidebar">
        <div className="tutor-sidebar-brand">
          <Link
            href="/tutor"
            className="tutor-brand"
          >
            <strong>
              MAT
            </strong>

            <span>
              Tutor
            </span>
          </Link>

          <small>
            Teaching workspace
          </small>
        </div>

        <TutorSidebarNav
          tutorName={
            session.tutor.name
          }
          email={
            session.user.email ||
            ""
          }
        />
      </aside>

      <main className="tutor-main" id="mat-tutor-content" tabIndex={-1}>
        {children}
      </main>
    </div>
  );
}
