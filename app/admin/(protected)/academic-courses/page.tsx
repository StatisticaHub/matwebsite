import {
  academicSubjectPlans,
  minimumPlannedLessons,
  plannedCourseCount,
  type AcademicCoursePlan,
} from "@/lib/academic-catalog";
import styles from "../academic/academic.module.css";

export const metadata = { title: "Academic Courses · MAT Admin" };

function CourseCard({ item }: { item: AcademicCoursePlan }) {
  return (
    <article className={styles.courseCard}>
      <div className={styles.courseMeta}><span>{item.code}</span></div>
      <h4>{item.title}</h4>
      <p>{item.purpose}</p>
      <div className={styles.courseMeta}>
        <span>Minimum {item.minimumLessons} lessons</span>
        <span>Target {item.targetLessons}</span>
        <span>Planned</span>
      </div>
    </article>
  );
}

export default function AcademicCoursesPage() {
  return (
    <div className="admin-page">
      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">MAT Tutor Academy curriculum</span>
          <h1>Academic courses</h1>
          <p>
            Structured undergraduate and postgraduate courses for tutor development,
            AI Tutor teaching intelligence and future student learning deployment.
          </p>
        </div>
      </header>

      <section className="admin-metrics admin-metrics-4">
        <div><span>Subjects</span><strong>{academicSubjectPlans.length}</strong></div>
        <div><span>Levels</span><strong>2</strong><small>UG + PG</small></div>
        <div><span>Planned courses</span><strong>{plannedCourseCount}</strong></div>
        <div><span>Minimum lessons</span><strong>{minimumPlannedLessons.toLocaleString()}+</strong></div>
      </section>

      <p className={styles.note}>
        MAT course standard: no full university-level course is considered complete
        with fewer than 30 substantial lessons. Most courses should mature toward
        36–50+ lessons, with depth determined by the subject rather than a fixed quota.
      </p>

      <section className="admin-panel admin-detail-card">
        {academicSubjectPlans.map((subject) => (
          <article className={styles.courseSubject} key={subject.key}>
            <header className={styles.courseSubjectHeader}>
              <h2>{subject.name}</h2>
              <p>{subject.description}</p>
            </header>

            <div className={styles.courseLevels}>
              <section className={styles.courseLevel}>
                <header><h3>Undergraduate</h3><p>{subject.undergraduate.length} planned courses</p></header>
                <div className={styles.courseList}>
                  {subject.undergraduate.map((item) => <CourseCard key={item.code} item={item} />)}
                </div>
              </section>

              <section className={styles.courseLevel}>
                <header><h3>Postgraduate</h3><p>{subject.postgraduate.length} planned courses</p></header>
                <div className={styles.courseList}>
                  {subject.postgraduate.map((item) => <CourseCard key={item.code} item={item} />)}
                </div>
              </section>
            </div>
          </article>
        ))}
      </section>
    </div>
  );
}
