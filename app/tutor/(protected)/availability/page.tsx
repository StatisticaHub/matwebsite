import Link from "next/link";

import TutorAvailabilityWeekEditor from "@/components/TutorAvailabilityWeekEditor";
import { saveTutorWeeklyAvailability } from "@/app/tutor/actions";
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
  timezone: string,
) {
  const date = new Date(`${dateString}T12:00:00Z`);

  return new Intl.DateTimeFormat("en-GB", {
    timeZone: timezone,
    weekday: "short",
    day: "numeric",
    month: "short",
  }).format(date);
}

function formatWeekRange(
  start: string,
  end: string,
  timezone: string,
) {
  const startDate = new Date(`${start}T12:00:00Z`);
  const endDate = new Date(`${end}T12:00:00Z`);

  const startLabel = new Intl.DateTimeFormat("en-GB", {
    timeZone: timezone,
    day: "numeric",
    month: "short",
  }).format(startDate);

  const endLabel = new Intl.DateTimeFormat("en-GB", {
    timeZone: timezone,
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
    tutor.timezone || "Europe/London";

  const today = isoDateInTimezone(timezone);

  const requestedWeek =
    query.week &&
    /^\d{4}-\d{2}-\d{2}$/.test(query.week)
      ? query.week
      : today;

  const weekStart = mondayOf(requestedWeek);
  const weekEnd = addDays(weekStart, 6);

  const previousWeek = addDays(weekStart, -7);
  const nextWeek = addDays(weekStart, 7);
  const currentWeek = mondayOf(today);

  const { data, error } = await supabase
    .from("tutor_availability_overrides")
    .select(
      "id,availability_date,mode,start_time,end_time",
    )
    .eq("tutor_id", tutor.id)
    .gte("availability_date", weekStart)
    .lte("availability_date", weekEnd)
    .order("availability_date")
    .order("start_time");

  if (error) {
    throw new Error(error.message);
  }

  const overrides =
    (data || []) as AvailabilityOverride[];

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
        label: formatWeekDate(
          date,
          timezone,
        ),
        unavailable,
        slots,
      };
    },
  );

  return (
    <div className="tutor-page">
      <header className="tutor-page-head">
        <div>
          <span className="tutor-eyebrow">
            Teaching schedule
          </span>

          <h1>Availability</h1>

          <p>
            Set the exact times you can teach for each
            week. Times below are shown in{" "}
            <strong>{timezone}</strong>.
          </p>
        </div>
      </header>

      {query.saved === "1" && (
        <div className="tutor-alert success">
          Availability saved for this week.
        </div>
      )}

      <section className="tutor-panel tutor-availability-calendar">
        <div className="tutor-availability-week-nav">
          <Link
            href={`/tutor/availability?week=${previousWeek}`}
            className="tutor-secondary-button"
          >
            ← Previous week
          </Link>

          <div>
            <span>Week</span>
            <strong>
              {formatWeekRange(
                weekStart,
                weekEnd,
                timezone,
              )}
            </strong>
          </div>

          <Link
            href={`/tutor/availability?week=${nextWeek}`}
            className="tutor-secondary-button"
          >
            Next week →
          </Link>
        </div>

        {weekStart !== currentWeek && (
          <div className="tutor-availability-current-link">
            <Link
              href={`/tutor/availability?week=${currentWeek}`}
            >
              Return to current week
            </Link>
          </div>
        )}

        <form
          action={saveTutorWeeklyAvailability}
          className="tutor-form"
        >
          <input
            type="hidden"
            name="weekStart"
            value={weekStart}
          />

          <div className="tutor-availability-settings">
            <label>
              <span>Timezone</span>

              <input
                name="timezone"
                defaultValue={timezone}
                placeholder="Europe/London"
                required
              />

              <small>
                Use an IANA timezone such as
                Europe/London, Asia/Kolkata or
                America/New_York.
              </small>
            </label>

            <div className="tutor-form-grid">
              <label>
                <span>
                  Weekly teaching capacity (hours)
                </span>

                <input
                  name="weeklyCapacityHours"
                  type="number"
                  min="0"
                  max="80"
                  step="0.5"
                  defaultValue={
                    tutor.weekly_capacity_hours ?? ""
                  }
                />
              </label>

              <label>
                <span>
                  Maximum active students
                </span>

                <input
                  name="maxActiveStudents"
                  type="number"
                  min="0"
                  max="100"
                  defaultValue={
                    tutor.max_active_students ?? ""
                  }
                />
              </label>
            </div>
          </div>

          <TutorAvailabilityWeekEditor
            days={days}
          />

          <label>
            <span>Availability notes</span>

            <textarea
              name="availabilityNotes"
              defaultValue={
                tutor.availability_notes || ""
              }
              placeholder="Anything the MAT team should know about your availability."
            />
          </label>

          <label className="tutor-check-single">
            <input
              type="checkbox"
              name="acceptsTrials"
              value="yes"
              defaultChecked={
                tutor.accepts_trials !== false
              }
            />

            <span>
              I am currently available for trial
              sessions
            </span>
          </label>

          <button
            className="tutor-primary-button"
            type="submit"
          >
            Save this week
          </button>
        </form>
      </section>
    </div>
  );
}
