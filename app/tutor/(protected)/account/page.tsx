import Link from "next/link";
import { redirect } from "next/navigation";
import { getTutorSession } from "@/lib/tutor-auth";
import { accountText, accountList, accountCapacity, accountTimezone, accountReviewStatus } from "@/lib/tutor-account-overview";

export const metadata = { title: "Tutor account" };
export const dynamic = "force-dynamic";

function ProfileList({ label, values }: { label: string; values: unknown }) {
  const items = accountList(values);
  return <div className="mat-tutor-profile-field"><dt>{label}</dt><dd>{items.length ? <ul className="mat-tutor-profile-tags">{items.map(item => <li key={item}>{item}</li>)}</ul> : "Not recorded"}</dd></div>;
}
function ProfileField({ label, value }: { label: string; value: string }) {
  return <div className="mat-tutor-profile-field"><dt>{label}</dt><dd>{value}</dd></div>;
}
export default async function TutorAccountPage() {
  const session = await getTutorSession();
  if (!session) redirect("/tutor/login?unauthorized=1");
  const tutor = session.tutor;
  const timezone = accountTimezone(tutor.timezone);
  return <div className="tutor-page mat-tutor-profile-page">
    <header className="tutor-page-head"><div><p className="tutor-eyebrow">Your workspace</p><h1>My account</h1><p>Review your teaching profile, availability and account details.</p></div></header>
    <section className="mat-tutor-profile-hero" aria-labelledby="tutor-profile-heading">
      <div><p>Active teaching account</p><h2 id="tutor-profile-heading">{accountText(tutor.name)}</h2><p>{accountText(tutor.headline)}</p></div>
      <Link href="/tutor/availability" className="mat-tutor-profile-hero-link">Manage availability</Link>
    </section>
    <div className="mat-tutor-profile-grid">
      <section className="tutor-panel mat-tutor-profile-panel" aria-labelledby="tutor-account-details">
        <h2 id="tutor-account-details">Account details</h2>
        <dl><ProfileField label="Sign-in email" value={accountText(session.user.email)} />
          <ProfileField label="Recorded contact email" value={accountText(tutor.email)} />
          <ProfileField label="Profile review" value={accountReviewStatus(tutor.onboarding_status)} />
          <ProfileField label="Verification" value={tutor.verified === true ? "Recorded as verified" : "Verification not recorded"} />
        </dl>
        <p>Contact MAT if your account details or qualifications need correcting. This page does not change your approved teaching profile.</p>
      </section>
      <section className="tutor-panel mat-tutor-profile-panel" aria-labelledby="tutor-preferences">
        <h2 id="tutor-preferences">Teaching preferences</h2>
        <dl><ProfileField label="Scheduling timezone" value={timezone.zone} />
          <ProfileField label="Weekly capacity" value={accountCapacity(tutor.weekly_capacity_hours, "hours")} />
          <ProfileField label="Maximum active students" value={accountCapacity(tutor.max_active_students, "students")} />
          <ProfileField label="Trial sessions" value={tutor.accepts_trials === true ? "Accepted" : tutor.accepts_trials === false ? "Not accepted" : "Not recorded"} />
        </dl>
        {timezone.fallback && <p role="note">Your stored timezone is missing or invalid. The workspace uses {timezone.zone} as a fallback. Confirm your timezone in Availability.</p>}
        <Link href="/tutor/availability" className="mat-tutor-profile-link">Edit teaching availability and preferences</Link>
      </section>
      <section className="tutor-panel mat-tutor-profile-panel" aria-labelledby="tutor-academic-profile">
        <h2 id="tutor-academic-profile">Academic profile</h2>
        <dl><ProfileList label="Subjects" values={tutor.subjects} /><ProfileList label="Academic levels" values={tutor.levels} /><ProfileList label="Specialisms" values={tutor.specialisms} /><ProfileList label="Languages" values={tutor.languages} />
          <ProfileField label="Qualifications" value={accountText(tutor.qualifications)} /><ProfileField label="Teaching experience" value={accountText(tutor.teaching_experience)} />
        </dl>
      </section>
      <section className="tutor-panel mat-tutor-profile-panel" aria-labelledby="tutor-help">
        <h2 id="tutor-help">Help and professional support</h2>
        <p>Use the existing MAT contact page for account corrections, technical issues or teaching support. Do not include student records, passwords or recording links in a general enquiry.</p>
        <div className="mat-tutor-profile-links"><Link href="/contact">Contact MAT</Link><Link href="/tutor/training">My training</Link><Link href="/tutor/earnings">My earnings</Link><Link href="/safeguarding">Safeguarding policy</Link><Link href="/privacy">Privacy policy</Link></div>
      </section>
    </div>
  </div>;
}
