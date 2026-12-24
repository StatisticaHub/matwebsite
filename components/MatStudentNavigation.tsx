import MatWorkspaceNav from "@/components/MatWorkspaceNav";

const destinations = [
  ["dashboard", "Overview"], ["courses", "My learning"],
  ["calendar", "Sessions"], ["assignments", "Assignments"],
  ["resources", "Library"],
] as const;

export default function MatStudentNavigation({ token, courseId, active }: {
  token: string; courseId?: string | null; active: string;
}) {
  const base = `/portal/${encodeURIComponent(token)}`;
  const course = courseId ? `&course=${encodeURIComponent(courseId)}` : "";
  const link = (view: string) => `${base}?view=${view}${course}`;
  const current = (view: string) => active === view ? "page" as const : undefined;
  const sessionSection = ["calendar", "lessons", "recordings"].includes(active);
  const learningSection = ["courses", "progress"].includes(active);
  const activeClass = (view: string) => active === view ? "is-active" :
    ((view === "calendar" && sessionSection) || (view === "courses" && learningSection)) ? "is-section-active" : undefined;
  return <MatWorkspaceNav className="portal-upgrade-nav mat-lms-nav mat-a05-nav" label="Student workspace" studentDisclosure>
    <span className="mat-lms-nav-label">Workspace</span>
    {destinations.map(([view, label]) => <a key={view} href={link(view)} aria-current={current(view)} className={activeClass(view)}>{label}</a>)}
    <a href="/portal/payments">Payments</a>
    {sessionSection && <>
      <span className="mat-lms-nav-label mat-a05-secondary-label">Sessions</span>
      <a href={link("lessons")} aria-current={current("lessons")} className={activeClass("lessons")}>Lesson history</a>
      {courseId && <a href={`${base}/recordings?course=${encodeURIComponent(courseId)}`} aria-current={current("recordings")} className={activeClass("recordings")}>Recordings</a>}
    </>}
    {learningSection && <>
      <span className="mat-lms-nav-label mat-a05-secondary-label">Learning record</span>
      <a href={link("progress")} aria-current={current("progress")} className={activeClass("progress")}>Progress</a>
    </>}
    <span className="mat-lms-nav-label">Account &amp; support</span>
    <a href="/portal/me">My account</a>
    <a href={link("help")} aria-current={current("help")} className={activeClass("help")}>Get help</a>
  </MatWorkspaceNav>;
}
