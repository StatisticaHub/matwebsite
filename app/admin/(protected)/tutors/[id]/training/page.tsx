import Link from "next/link";
import { getAdminSession } from "@/lib/admin-auth";
import { completeTutorRows, tutorDate } from "@/lib/admin-tutor-overview";
import { notFound, redirect } from "next/navigation";

import {
  assignTutorTrainingCourse,
  removeTutorTrainingCourse,
  updateTutorTrainingStatus,
} from "@/app/admin/tutor-training-actions";

import { createAdminClient } from "@/lib/supabase/admin";

export const metadata = {
  title: "Tutor Training",
};

export const dynamic = "force-dynamic";

type Params = Promise<{
  id: string;
}>;

type SearchParams = Promise<{
  assigned?: string;
  updated?: string;
  removed?: string;
}>;

type Course = {
  id: string;
  code: string;
  title: string;
  lifecycle_status: string;
};

type Enrollment = {
  id: string;
  tutor_id: string;
  course_id: string;
  status: string;
  assigned_at: string;
  started_at: string | null;
  completed_at: string | null;
};

function formatDate(
  value: string | null,
) {
  return tutorDate(value, false);
}

export default async function TutorTrainingAdminPage({
  params,
  searchParams,
}: {
  params: Params;
  searchParams: SearchParams;
}) {
  const { id } = await params;
  const query = await searchParams;
  if (!await getAdminSession()) redirect("/admin/login");
  const supabase = createAdminClient();

  const [
    tutorResult,
    coursesResult,
    enrollmentsResult,
  ] = await Promise.all([
    supabase
      .from("tutors")
      .select("id,name,email,status")
      .eq("id", id)
      .maybeSingle(),

    supabase
      .from("academic_courses")
      .select(
        "id,code,title,lifecycle_status", { count: "exact" },
      )
      .order("code"),

    supabase
      .from("tutor_course_enrollments")
      .select(
        "id,tutor_id,course_id,status,assigned_at,started_at,completed_at", { count: "exact" },
      )
      .eq("tutor_id", id)
      .order("assigned_at", {
        ascending: false,
      }),
  ]);

  if (
    tutorResult.error ||
    !tutorResult.data
  ) {
    notFound();
  }

  if (coursesResult.error) {
    throw new Error(
      coursesResult.error.message,
    );
  }

  if (enrollmentsResult.error) {
    throw new Error(
      enrollmentsResult.error.message,
    );
  }

  const tutor = tutorResult.data;

  const courses =
    completeTutorRows(coursesResult) as Course[];

  const enrollments =
    completeTutorRows(enrollmentsResult) as Enrollment[];

  if (enrollments.some(item => item.tutor_id !== id)) throw new Error("Unexpected tutor training record.");

  const courseById = new Map(
    courses.map((course) => [
      course.id,
      course,
    ]),
  );

  const enrolledCourseIds = new Set(
    enrollments.map(
      (enrollment) =>
        enrollment.course_id,
    ),
  );

  const availableCourses =
    courses.filter(
      (course) =>
        !enrolledCourseIds.has(
          course.id,
        ),
    );

  return (
    <div className="admin-page">
      <div className="admin-breadcrumb">
        <Link href="/admin/tutors">
          ← Tutor records
        </Link>

        <Link
          href={`/admin/tutors/${id}`}
        >
          {tutor.name}
        </Link>

        <span>Tutor Training</span>
      </div>

      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">
            Tutor development
          </span>

          <h1>Tutor Training</h1>

          <p>
            Assign MAT academic courses to{" "}
            <strong>
              {tutor.name}
            </strong>{" "}
            for structured tutor development.
          </p>
        </div>

        <Link
          className="admin-secondary-button"
          href={`/admin/tutors/${id}`}
        >
          Back to tutor
        </Link>
      </header>

      {query.assigned === "1" && (
        <div className="admin-inline-message success">
          Training course assigned.
        </div>
      )}

      {query.updated === "1" && (
        <div className="admin-inline-message success">
          Training status updated.
        </div>
      )}

      {query.removed === "1" && (
        <div className="admin-inline-message success">
          Training course removed.
        </div>
      )}

      <div className="admin-tutor-layout">
        <section className="admin-panel admin-detail-card">
          <div className="admin-card-head">
            <div>
              <span className="admin-eyebrow">
                Assigned training
              </span>

              <h2>
                {enrollments.length} course
                {enrollments.length === 1
                  ? ""
                  : "s"}
              </h2>
            </div>
          </div>

          {!enrollments.length ? (
            <div className="admin-empty">
              No Tutor Training courses
              assigned yet.
            </div>
          ) : (
            <div className="admin-list">
              {enrollments.map(
                (enrollment) => {
                  const course =
                    courseById.get(
                      enrollment.course_id,
                    );

                  return (
                    <article
                      key={enrollment.id}
                      className="admin-panel admin-action-card"
                    >
                      <div className="admin-card-head">
                        <div>
                          <span className="admin-eyebrow">
                            {course?.code ||
                              "Course"}
                          </span>

                          <h3>
                            {course?.title ||
                              "Academic course"}
                          </h3>
                        </div>

                        <span className="admin-status">
                          {enrollment.status}
                        </span>
                      </div>

                      <dl className="admin-tutor-record-summary">
                        <div>
                          <dt>Assigned</dt>
                          <dd>
                            {formatDate(
                              enrollment.assigned_at,
                            )}
                          </dd>
                        </div>

                        <div>
                          <dt>Started</dt>
                          <dd>
                            {formatDate(
                              enrollment.started_at,
                            )}
                          </dd>
                        </div>

                        <div>
                          <dt>Completed</dt>
                          <dd>
                            {formatDate(
                              enrollment.completed_at,
                            )}
                          </dd>
                        </div>
                      </dl>

                      <form
                        action={
                          updateTutorTrainingStatus
                        }
                        className="admin-form-grid-2"
                      >
                        <input
                          type="hidden"
                          name="tutorId"
                          value={id}
                        />

                        <input
                          type="hidden"
                          name="enrollmentId"
                          value={
                            enrollment.id
                          }
                        />

                        <label>
                          <span>Status</span>

                          <select
                            name="status"
                            defaultValue={
                              enrollment.status
                            }
                          >
                            <option value="assigned">
                              Assigned
                            </option>

                            <option value="active">
                              Active
                            </option>

                            <option value="paused">
                              Paused
                            </option>

                            <option value="completed">
                              Completed
                            </option>

                            <option value="withdrawn">
                              Withdrawn
                            </option>
                          </select>
                        </label>

                        <button
                          className="admin-secondary-button"
                          type="submit"
                        >
                          Update status
                        </button>
                      </form>

                      <form
                        action={
                          removeTutorTrainingCourse
                        }
                      >
                        <input
                          type="hidden"
                          name="tutorId"
                          value={id}
                        />

                        <input
                          type="hidden"
                          name="enrollmentId"
                          value={
                            enrollment.id
                          }
                        />

                        <button
                          className="admin-danger-button"
                          type="submit"
                        >
                          Remove training course
                        </button>
                      </form>
                    </article>
                  );
                },
              )}
            </div>
          )}
        </section>

        <aside className="admin-detail-side">
          <section className="admin-panel admin-action-card">
            <span className="admin-eyebrow">
              Assign course
            </span>

            <h2>Add Tutor Training</h2>

            <p className="admin-help">
              The tutor will see assigned
              courses in their Tutor Training
              portal.
            </p>

            {availableCourses.length ? (
              <form
                action={
                  assignTutorTrainingCourse
                }
              >
                <input
                  type="hidden"
                  name="tutorId"
                  value={id}
                />

                <label>
                  <span>Academic course</span>

                  <select
                    name="courseId"
                    required
                    defaultValue=""
                  >
                    <option
                      value=""
                      disabled
                    >
                      Select a course
                    </option>

                    {availableCourses.map(
                      (course) => (
                        <option
                          key={course.id}
                          value={course.id}
                        >
                          {course.code} ·{" "}
                          {course.title}
                        </option>
                      ),
                    )}
                  </select>
                </label>

                <button
                  className="admin-primary-button"
                  type="submit"
                >
                  Assign course
                </button>
              </form>
            ) : (
              <div className="admin-empty">
                All available academic
                courses are already assigned.
              </div>
            )}
          </section>

          <section className="admin-panel admin-action-card">
            <h2>How this works</h2>

            <p className="admin-help">
              Tutor Training assignments are
              independent from student course
              enrollments and tutoring
              engagements.
            </p>

            <p className="admin-help">
              Tutors can read the full course,
              modules and lessons from their
              own portal.
            </p>
          </section>
        </aside>
      </div>
    </div>
  );
}
