import Link from "next/link";

import TutorAvailabilityWeekEditor from "@/components/TutorAvailabilityWeekEditor";
import { saveTutorWeeklyAvailability } from "@/app/tutor/actions";
import { isAvailabilityDate } from "@/lib/tutor-availability";
import { DEFAULT_TIME_ZONE, normalizeTimeZone } from "@/lib/time-zone";
import { sessionRows } from "@/lib/tutor-session-overview";
import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";

export const metadata = {
  title: "Tutor availability",
};

export const dynamic = "force-dynamic";

type SearchParams = Promise<{
  week?: string;
  saved?: string;
}>;

type AvailabilityOverride = {
  id: string;
  availability_date: string;
  mode: "available" | "unavailable";
  start_time: string | null;
  end_time: string | null;
};

function isoDateInTimezone(
  timezone: string,
  date = new Date(),
) {
  const formatter = new Intl.DateTimeFormat("en-GB", {
    timeZone: timezone,
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
  });

  const parts = formatter.formatToParts(date);

  const year =
    parts.find((part) => part.type === "year")?.value ||
    "1970";

  const month =
    parts.find((part) => part.type === "month")?.value ||
    "01";

  const day =
    parts.find((part) => part.type === "day")?.value ||
    "01";

  return `${year}-${month}-${day}`;
}

function addDays(
  dateString: string,
  amount: number,
) {
  const date = new Date(`${dateString}T12:00:00Z`);
  date.setUTCDate(date.getUTCDate() + amount);

  return date.toISOString().slice(0, 10);
}

function mondayOf(dateString: string) {
  const date = new Date(`${dateString}T12:00:00Z`);

  const weekday = date.getUTCDay();

  const offset =
    weekday === 0
      ? -6
      : 1 - weekday;

  date.setUTCDate(
    date.getUTCDate() + offset,
  );

  return date.toISOString().slice(0, 10);
}

function formatWeekDate(
  dateString: string,
) {
  const date = new Date(`${dateString}T12:00:00Z`);

  return new Intl.DateTimeFormat("en-GB", {
    timeZone: "UTC",
    weekday: "short",
    day: "numeric",
    month: "short",
  }).format(date);
}

function formatWeekRange(
  start: string,
  end: string,
) {
  const startDate = new Date(`${start}T12:00:00Z`);
  const endDate = new Date(`${end}T12:00:00Z`);

  const startLabel = new Intl.DateTimeFormat("en-GB", {
    timeZone: "UTC",
    day: "numeric",
    month: "short",
  }).format(startDate);

  const endLabel = new Intl.DateTimeFormat("en-GB", {
    timeZone: "UTC",
    day: "numeric",
    month: "short",
    year: "numeric",
  }).format(endDate);

  return `${startLabel} – ${endLabel}`;
}

export default async function TutorAvailabilityPage({
  searchParams,
}: {
  searchParams: SearchParams;
}) {
  const auth = await getTutorSession();

  if (!auth) {
    return null;
  }

  const query = await searchParams;
  const tutor = auth.tutor;
  const supabase = createAdminClient();

  const timezone =
    normalizeTimeZone(tutor.timezone, DEFAULT_TIME_ZONE);

  const today = isoDateInTimezone(timezone);

  const requestedWeek =
    query.week &&
    isAvailabilityDate(query.week)
      ? query.week
      : today;

  const weekStart = mondayOf(requestedWeek);
  const weekEnd = addDays(weekStart, 6);

  const previousWeek = addDays(weekStart, -7);
  const nextWeek = addDays(weekStart, 7);
  const currentWeek = mondayOf(today);

  const result = await supabase
    .from("tutor_availability_overrides")
    .select(
      "id,availability_date,mode,start_time,end_time", { count: "exact" },
    )
    .eq("tutor_id", tutor.id)
    .gte("availability_date", weekStart)
    .lte("availability_date", weekEnd)
    .order("availability_date")
    .order("start_time");

  const overrides = sessionRows(result) as AvailabilityOverride[];

  const days = Array.from(
    { length: 7 },
    (_, index) => {
      const date = addDays(weekStart, index);

      const rows = overrides.filter(
        (row) =>
          row.availability_date === date,
      );

      const unavailable = rows.some(
        (row) =>
          row.mode === "unavailable" &&
          !row.start_time &&
          !row.end_time,
      );

      const slots = rows
        .filter(
          (row) =>
            row.mode === "available" &&
            row.start_time &&
            row.end_time,
        )
        .map((row) => ({
          start: row.start_time!.slice(0, 5),
          end: row.end_time!.slice(0, 5),
        }));

      return {
        date,
        label: formatWeekDate(date),
        unavailable,
        slots,
      };
    },
  );

  return (
    <div className="tutor-page mat-availability-page">
      <header className="tutor-page-head">
        <div>
          <h1>Availability</h1>
          <p>Set your date-specific teaching availability. All times use {timezone}.</p>
        </div>
        <Link className="tutor-secondary-button" href="/tutor/sessions">View sessions</Link>
      </header>

      {query.saved === "1" && <p className="mat-availability-success" role="status">Availability saved.</p>}

      <section className="mat-availability-card">
        <nav className="mat-availability-navigation" aria-label="Availability week">
          <Link href={`/tutor/availability?week=${previousWeek}`} className="tutor-secondary-button" aria-label="Previous week">← Previous</Link>
          <div>
            <h2>{formatWeekRange(weekStart, weekEnd)}</h2>
            {weekStart === currentWeek ? <small>Current week</small> : <Link href={`/tutor/availability?week=${currentWeek}`}>Return to current week</Link>}
          </div>
          <Link href={`/tutor/availability?week=${nextWeek}`} className="tutor-secondary-button" aria-label="Next week">Next →</Link>
        </nav>
        <form action={saveTutorWeeklyAvailability} className="tutor-form mat-availability-form">
          <input type="hidden" name="weekStart" value={weekStart} />
          <p className="mat-availability-hint">Add teaching times for individual dates, or mark a day unavailable. A day with no times has no availability override. Time slots apply to this week; teaching preferences apply to your account.</p>
          <TutorAvailabilityWeekEditor key={weekStart} days={days} />
          <details className="mat-availability-settings">
            <summary>Teaching preferences <span>Timezone, capacity and trial sessions</span></summary>
            <div className="mat-availability-settings-body">
              <label><span>Timezone</span><input name="timezone" defaultValue={timezone} required placeholder="Europe/London" /><small>Use an IANA timezone, e.g. Europe/London or Asia/Kolkata.</small></label>
              <div className="tutor-form-grid">
                <label><span>Weekly teaching capacity (hours)</span><input name="weeklyCapacityHours" type="number" min="0" max="80" step="0.5" defaultValue={tutor.weekly_capacity_hours ?? ""} /></label>
                <label><span>Maximum active students</span><input name="maxActiveStudents" type="number" min="0" max="100" defaultValue={tutor.max_active_students ?? ""} /></label>
              </div>
              <label><span>Availability notes</span><textarea name="availabilityNotes" defaultValue={tutor.availability_notes || ""} placeholder="Scheduling preferences for the MAT team." /></label>
              <label className="tutor-check-single"><input type="checkbox" name="acceptsTrials" value="yes" defaultChecked={tutor.accepts_trials !== false} /><span>Available for trial sessions</span></label>
            </div>
          </details>
          <div className="mat-availability-save">
            <small>Save before navigating to another week. Existing bookings are not rescheduled.</small>
            <button className="tutor-primary-button" type="submit">Save availability</button>
          </div>
        </form>
      </section>
    </div>
  );
}
