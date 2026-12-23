import MatWorkspaceNav from "@/components/MatWorkspaceNav";

const destinations = [
  ["dashboard", "Overview"], ["courses", "My learning"],
  ["calendar", "Sessions"], ["assignments", "Assignments"],
  ["resources", "Library"], ["lessons", "Lesson history"], ["progress", "Progress"],
] as const;

export default function MatStudentNavigation({ token, courseId, active }: {
  token: string; courseId?: string | null; active: string;
}) {
  const base = `/portal/${encodeURIComponent(token)}`;
  const course = courseId ? `&course=${encodeURIComponent(courseId)}` : "";
  const link = (view: string) => `${base}?view=${view}${course}`;
  const current = (view: string) => active === view ? "page" as const : undefined;
  return <MatWorkspaceNav className="portal-upgrade-nav mat-lms-nav" label="Student workspace">
    <span className="mat-lms-nav-label">Learning</span>
    {destinations.map(([view, label]) => <a key={view} href={link(view)} aria-current={current(view)} className={active === view ? "is-active" : undefined}>{label}</a>)}
    {courseId && <a href={`${base}/recordings?course=${encodeURIComponent(courseId)}`} aria-current={current("recordings")} className={active === "recordings" ? "is-active" : undefined}>Recordings</a>}
    <span className="mat-lms-nav-label">Account</span>
    <a href="/portal/payments">My payments</a>
    <span className="mat-lms-nav-label">Support</span>
    <a href={link("help")} aria-current={current("help")} className={active === "help" ? "is-active" : undefined}>Get help</a>
  </MatWorkspaceNav>;
}
