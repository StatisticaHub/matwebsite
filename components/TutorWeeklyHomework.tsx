import { getTutorSession } from "@/lib/tutor-auth";
import { completeHomeworkRows, homeworkBatches, safeHomeworkUrl, homeworkDueLabel, latestOwnedSubmissions } from "@/lib/tutor-homework-overview";
import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  DEFAULT_TIME_ZONE,
  formatDateTimeInTimeZone,
  normalizeTimeZone,
} from "@/lib/time-zone";

import {
  homeworkStatusLabels,
  homeworkStatuses,
  type HomeworkStatus,
} from "@/lib/delivery-data";

import {
  createTutorHomeworkInWeek,
  reviewTutorHomeworkInWeek,
} from "@/app/tutor/week-actions";


type SessionOption = {
  id: string;
  topic: string;

  scheduled_for:
    | string
    | null;

  week_position:
    | number
    | null;
};


type HomeworkRow = {
  id: string;
  created_at: string;

  engagement_id: string;

  week_id:
    | string
    | null;

  session_id:
    | string
    | null;

  title: string;

  description:
    | string
    | null;

  due_date:
    | string
    | null;

  status:
    HomeworkStatus;

  tutor_feedback:
    | string
    | null;
};


type SubmissionRow = {
  id: string;
  homework_id: string;
  student_id: string;

  note:
    | string
    | null;

  submission_url:
    | string
    | null;

  submitted_at: string;
};


export default async function TutorWeeklyHomework({
  engagementId,
  weekId,
  sessions,
  timeZone,
}: {
  engagementId: string;
  weekId: string;

  sessions:
    SessionOption[];

  timeZone?:
    | string
    | null;
}) {

  const viewerTimeZone =
    normalizeTimeZone(
      timeZone,
      DEFAULT_TIME_ZONE,
    );


  const formatDateTime = (
    value:
      | string
      | null,
  ) => {
    if (!value) {
      return "Not submitted";
    }

    return formatDateTimeInTimeZone(
      value,
      viewerTimeZone,
    );
  };
  const auth = await getTutorSession();
  if (!auth) return null;
  const supabase = createAdminClient();
  const engagementResult = await supabase.from("tutoring_engagements")
    .select("id,student_id,tutor_id").eq("id", engagementId).eq("tutor_id", auth.tutor.id).maybeSingle();
  if (engagementResult.error || !engagementResult.data || engagementResult.data.tutor_id !== auth.tutor.id || !engagementResult.data.student_id) return null;
  const weekResult = await supabase.from("tutoring_weeks").select("id,engagement_id")
    .eq("id", weekId).eq("engagement_id", engagementId).maybeSingle();
  if (weekResult.error || !weekResult.data || weekResult.data.engagement_id !== engagementId) return null;
  const homeworkResult = await supabase.from("homework")
    .select("id,created_at,engagement_id,week_id,session_id,title,description,due_date,status,tutor_feedback", { count: "exact" })
    .eq("engagement_id", engagementId).eq("week_id", weekId).order("created_at", { ascending: false });
  const homework = completeHomeworkRows(homeworkResult) as HomeworkRow[];
  const studentId = String(engagementResult.data.student_id);
  const owners = new Map(homework.map(item => [item.id, studentId] as const));
  const submissions: SubmissionRow[] = [];
  for (const batch of homeworkBatches([...owners.keys()])) {
    const result = await supabase.from("homework_submissions")
      .select("id,homework_id,student_id,note,submission_url,submitted_at", { count: "exact" })
      .in("homework_id", batch).eq("student_id", studentId).order("submitted_at", { ascending: false });
    submissions.push(...completeHomeworkRows(result) as SubmissionRow[]);
  }
  const submissionByHomework = latestOwnedSubmissions(submissions, owners);

  const sessionById =
    new Map(
      sessions.map(
        (session) => [
          session.id,
          session,
        ],
      ),
    );


  return (
    <section className="tutor-week-homework">

      <div className="tutor-week-homework-head">

        <div>

          <span className="tutor-eyebrow">
            Practice
          </span>

          <h3>
            Homework &
            assignments
          </h3>

          <p>
            Assign work to the
            whole week or attach it
            to a specific session.
          </p>

        </div>


        <strong>
          {
            homework.length
          }{" "}
          item
          {homework.length === 1
            ? ""
            : "s"}
        </strong>

      </div>


      <details className="tutor-week-homework-create">

        <summary>
          + Assign homework
        </summary>


        <form
          action={
            createTutorHomeworkInWeek
          }
          className="tutor-form"
        >

          <input
            type="hidden"
            name="weekId"
            value={
              weekId
            }
          />


          <label>

            <span>
              Attach to
            </span>

            <select
              name="sessionId"
              defaultValue=""
            >

              <option value="">
                Whole week
              </option>


              {sessions.map(
                (
                  session,
                  index,
                ) => (
                  <option
                    key={
                      session.id
                    }
                    value={
                      session.id
                    }
                  >
                    Session{" "}
                    {session.week_position ||
                      index +
                        1}
                    {" — "}
                    {session.topic}
                  </option>
                ),
              )}

            </select>

          </label>


          <label>

            <span>
              Homework title
            </span>

            <input
              name="title"
              maxLength={500}
              placeholder="e.g. Regression practice — Questions 1–10"
              required
            />

          </label>


          <label>

            <span>
              Instructions
            </span>

            <textarea
              name="description"
              placeholder="What should the student complete, revise, read, code or submit?"
            />

          </label>


          <label>

            <span>
              Due date
            </span>

            <input
              name="dueDate"
              type="date"
            />

          </label>


          <label className="tutor-week-notify-toggle">

            <input
              type="checkbox"
              name="notifyStudent"
              defaultChecked
            />

            <span>
              Email the student
              when this homework
              is assigned
            </span>

          </label>


          <button
            className="tutor-primary-button"
            type="submit"
          >
            Assign homework
          </button>

        </form>

      </details>


      <div className="tutor-week-homework-list">

        {homework.map(
          (item) => {

            const session =
              item.session_id
                ? sessionById.get(
                    item.session_id,
                  ) ||
                  null
                : null;


            const submission =
              submissionByHomework.get(
                item.id,
              ) ||
              null;


            const submissionUrl =
              safeHomeworkUrl(
                submission
                  ?.submission_url,
              );


            return (
              <article
                className="tutor-week-homework-card"
                key={
                  item.id
                }
              >

                <div className="tutor-week-homework-card-head">

                  <div>

                    <span className="tutor-week-homework-context">
                      {session
                        ? `Session ${
                            session.week_position ||
                            sessions.findIndex(
                              (
                                candidate,
                              ) =>
                                candidate.id ===
                                session.id,
                            ) +
                              1
                          }`
                        : "Whole week"}
                    </span>

                    <h4>
                      {
                        item.title
                      }
                    </h4>

                  </div>


                  <span
                    className={`tutor-status ${item.status}`}
                  >
                    {
                      homeworkStatusLabels[
                        item.status
                      ]
                    }
                  </span>

                </div>


                {session && (
                  <p className="tutor-week-homework-session">
                    {
                      session.topic
                    }
                  </p>
                )}


                <small>
                  {item.due_date
                    ? `Due ${homeworkDueLabel(
                        item.due_date,
                      )}`
                    : "No due date"}
                </small>


                {item.description && (
                  <p>
                    {
                      item.description
                    }
                  </p>
                )}


                {submission && (
                  <div className="tutor-week-submission">

                    <strong>
                      Student submission
                    </strong>

                    <span>
                      {formatDateTime(
                        submission.submitted_at,
                      )}
                    </span>

                    {submission.note && (
                      <p>
                        {
                          submission.note
                        }
                      </p>
                    )}

                    {submissionUrl && (
                      <a
                        href={
                          submissionUrl
                        }
                        target="_blank"
                        rel="noopener noreferrer"
                      >
                        Open submitted
                        work ↗
                      </a>
                    )}

                  </div>
                )}


                {item.tutor_feedback && (
                  <div className="tutor-week-feedback-preview">

                    <strong>
                      Current feedback
                    </strong>

                    <p>
                      {
                        item.tutor_feedback
                      }
                    </p>

                  </div>
                )}


                <details className="tutor-week-homework-review">

                  <summary>
                    Review / update
                  </summary>


                  <form
                    action={
                      reviewTutorHomeworkInWeek
                    }
                    className="tutor-form"
                  >

                    <input
                      type="hidden"
                      name="homeworkId"
                      value={
                        item.id
                      }
                    />


                    <label>

                      <span>
                        Status
                      </span>

                      <select
                        name="status"
                        defaultValue={
                          item.status
                        }
                      >

                        {homeworkStatuses.map(
                          (
                            status,
                          ) => (
                            <option
                              key={
                                status
                              }
                              value={
                                status
                              }
                            >
                              {
                                homeworkStatusLabels[
                                  status
                                ]
                              }
                            </option>
                          ),
                        )}

                      </select>

                    </label>


                    <label>

                      <span>
                        Tutor feedback
                      </span>

                      <textarea
                        name="feedback"
                        defaultValue={
                          item.tutor_feedback ||
                          ""
                        }
                        placeholder="Feedback, corrections, strengths and what to do next."
                      />

                    </label>


                    <label className="tutor-week-notify-toggle">

                      <input
                        type="checkbox"
                        name="notifyStudent"
                        defaultChecked
                      />

                      <span>
                        Email this update
                        to the student
                      </span>

                    </label>


                    <button
                      className="tutor-secondary-button"
                      type="submit"
                    >
                      Save homework
                      update
                    </button>

                  </form>

                </details>

              </article>
            );
          },
        )}


        {!homework.length && (
          <div className="tutor-empty">
            No homework has been
            assigned for this week.
          </div>
        )}

      </div>

    </section>
  );
}
