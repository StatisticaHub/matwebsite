import Link from "next/link";
import { createAdminClient } from "@/lib/supabase/admin";
import styles from "../academic/academic.module.css";

export const metadata = {
  title: "Academic Courses · MAT Admin",
};

export const dynamic = "force-dynamic";

type SubjectRow = {
  id: string;
  slug: string;
  name: string;
  description: string | null;
  lifecycle_status: string;
  sort_order: number;
};

type CourseRow = {
  id: string;
  subject_id: string;
  slug: string;
  code: string;
  title: string;
  description: string | null;
  academic_level: "undergraduate" | "postgraduate";
  minimum_lessons: number;
  target_min_lessons: number;
  target_max_lessons: number;
  lifecycle_status: string;
  sort_order: number;
  benchmark_note: string | null;
};

function CourseCard({ course }: { course: CourseRow }) {
  return (
    <Link
      href={`/admin/academic-courses/${course.id}`}
      className={`${styles.courseCard} ${styles.courseLink}`}
    >
      <div className={styles.courseMeta}>
        <span>{course.code}</span>
        <span>{course.lifecycle_status}</span>
      </div>

      <h4>{course.title}</h4>

      {course.description ? <p>{course.description}</p> : null}

      <div className={styles.courseMeta}>
        <span>Minimum {course.minimum_lessons} lessons</span>
        <span>
          Target {course.target_min_lessons}–{course.target_max_lessons}
        </span>
      </div>
    </Link>
  );
}

export default async function AcademicCoursesPage() {
  const supabase = createAdminClient();

  const [subjectResult, courseResult] = await Promise.all([
    supabase
      .from("academic_subjects")
      .select(
        "id,slug,name,description,lifecycle_status,sort_order",
      )
      .in("slug", [
        "statistics",
        "medical-statistics",
        "mathematics",
        "bioinformatics",
        "data-science",
      ])
      .order("sort_order")
      .order("name"),

    supabase
      .from("academic_courses")
      .select(
        "id,subject_id,slug,code,title,description,academic_level,minimum_lessons,target_min_lessons,target_max_lessons,lifecycle_status,sort_order,benchmark_note",
      )
      .order("sort_order")
      .order("title"),
  ]);

  if (subjectResult.error) {
    throw new Error(subjectResult.error.message);
  }

  if (courseResult.error) {
    throw new Error(courseResult.error.message);
  }

  const subjects = (subjectResult.data || []) as SubjectRow[];
  const courses = (courseResult.data || []) as CourseRow[];

  const undergraduateCount = courses.filter(
    (course) => course.academic_level === "undergraduate",
  ).length;

  const postgraduateCount = courses.filter(
    (course) => course.academic_level === "postgraduate",
  ).length;

  const minimumLessons = courses.reduce(
    (total, course) => total + course.minimum_lessons,
    0,
  );

  return (
    <div className="admin-page">
      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">
            Benchmark-driven MAT curriculum
          </span>
          <h1>Academic courses</h1>
          <p>
            Production course catalogue across Statistics, Medical Statistics,
            Mathematics, Bioinformatics and Data Science. Courses are independently
            authored by MAT while benchmarked for breadth and depth against leading
            university curricula.
          </p>
        </div>
      </header>

      <section className="admin-metrics admin-metrics-4">
        <div>
          <span>Subjects</span>
          <strong>{subjects.length}</strong>
        </div>
        <div>
          <span>Undergraduate</span>
          <strong>{undergraduateCount}</strong>
          <small>production course records</small>
        </div>
        <div>
          <span>Postgraduate</span>
          <strong>{postgraduateCount}</strong>
          <small>production course records</small>
        </div>
        <div>
          <span>Minimum lesson capacity</span>
          <strong>{minimumLessons.toLocaleString()}+</strong>
        </div>
      </section>

      <p className={styles.note}>
        MAT course standard: every full university-level course contains at least
        30 substantial lessons. Benchmark universities guide curriculum breadth
        and depth only; MAT does not claim affiliation, endorsement or course
        equivalence.
      </p>

      <section className="admin-panel admin-detail-card">
        {subjects.map((subject) => {
          const subjectCourses = courses.filter(
            (course) => course.subject_id === subject.id,
          );

          const undergraduate = subjectCourses.filter(
            (course) => course.academic_level === "undergraduate",
          );

          const postgraduate = subjectCourses.filter(
            (course) => course.academic_level === "postgraduate",
          );

          return (
            <article
              className={styles.courseSubject}
              key={subject.id}
            >
              <header className={styles.courseSubjectHeader}>
                <div>
                  <h2>{subject.name}</h2>
                  {subject.description ? (
                    <p>{subject.description}</p>
                  ) : null}
                </div>

                <div className={styles.courseMeta}>
                  <span>{subjectCourses.length} courses</span>
                  <span>{subject.lifecycle_status}</span>
                </div>
              </header>

              <div className={styles.courseLevels}>
                <section className={styles.courseLevel}>
                  <header>
                    <h3>Undergraduate</h3>
                    <p>{undergraduate.length} courses</p>
                  </header>

                  <div className={styles.courseList}>
                    {undergraduate.map((course) => (
                      <CourseCard
                        key={course.id}
                        course={course}
                      />
                    ))}
                  </div>
                </section>

                <section className={styles.courseLevel}>
                  <header>
                    <h3>Postgraduate</h3>
                    <p>{postgraduate.length} courses</p>
                  </header>

                  <div className={styles.courseList}>
                    {postgraduate.map((course) => (
                      <CourseCard
                        key={course.id}
                        course={course}
                      />
                    ))}
                  </div>
                </section>
              </div>
            </article>
          );
        })}
      </section>
    </div>
  );
}
