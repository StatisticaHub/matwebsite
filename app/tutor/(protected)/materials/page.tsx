import { notFound } from "next/navigation";
import { completeHomeworkRows } from "@/lib/tutor-homework-overview";
import Link from "next/link";
import styles from "./materials.module.css";

import LearningMaterialUploadForm from "@/components/LearningMaterialUploadForm";

import LearningMaterialsList, {
  type LearningMaterialListItem,
} from "@/components/LearningMaterialsList";

import { getTutorSession } from "@/lib/tutor-auth";
import { createAdminClient } from "@/lib/supabase/admin";

export const metadata = {
  title: "Teaching library",
};

export const dynamic =
  "force-dynamic";

type SearchParams = Promise<{
  engagement?: string;
  view?: string;
}>;

export default async function TutorMaterialsPage({
  searchParams,
}: {
  searchParams: SearchParams;
}) {
  const auth =
    await getTutorSession();

  if (!auth) {
    return null;
  }

  const query =
    await searchParams;

  const supabase =
    createAdminClient();

  const engagementResult =
    await supabase
      .from(
        "tutoring_engagements",
      )
      .select(
        "id,status,student_id,subject,title,module,current_focus,students(id,name,academic_level,institution,programme)", { count: "exact" },
      )
      .eq(
        "tutor_id",
        auth.tutor.id,
      )
      .order(
        "status",
        {
          ascending: true,
        },
      )
      .order(
        "created_at",
        {
          ascending: false,
        },
      );

  const engagements = completeHomeworkRows(engagementResult) as any[];

  const requested =
    String(
      query.engagement ||
        "",
    );

  if (requested && !engagements.some(item => item.id === requested)) notFound();

  const selected =
    engagements.find(
      (item) =>
        item.id ===
        requested,
    ) ||
    engagements.find(
      (item) =>
        item.status ===
        "active",
    ) ||
    engagements[0] ||
    null;

  let materials:
    LearningMaterialListItem[] =
      [];

  if (selected) {
    const materialsResult =
      await supabase
        .from(
          "learning_materials",
        )
        .select(
          "id,created_at,title,description,category,uploaded_by_role,original_filename,mime_type,size_bytes,session_id,visible_to_student", { count: "exact" },
        )
        .eq(
          "engagement_id",
          selected.id,
        )
        .eq("student_id", selected.student_id)
        .eq(
          "status",
          "active",
        )
        .eq(
          "visible_to_tutor",
          true,
        )
        .order(
          "created_at",
          {
            ascending: false,
          },
        );

    materials = completeHomeworkRows(materialsResult) as LearningMaterialListItem[];
  }

  const tutorMaterials =
    materials.filter(
      (item) =>
        item.uploaded_by_role !==
        "student",
    );

  const studentUploads =
    materials.filter(
      (item) =>
        item.uploaded_by_role ===
        "student",
    );

  const view = query.view === "uploads" ? "uploads" : "teaching";
  const selectedMaterials = view === "uploads" ? studentUploads : tutorMaterials;
  const studentGroups = new Map<string, typeof engagements>();
  for (const item of engagements) {
    const key = item.student_id || item.id;
    const group = studentGroups.get(key) || [];
    group.push(item);
    studentGroups.set(key, group);
  }

  function studentName(item: (typeof engagements)[number]) {
    const student = Array.isArray(item.students) ? item.students[0] : item.students;
    return student?.name || "Student";
  }

  function courseLabel(item: (typeof engagements)[number]) {
    return item.title || item.module || item.current_focus || item.subject || "Tutoring";
  }

  function libraryUrl(tab: "teaching" | "uploads") {
    return `/tutor/materials?engagement=${encodeURIComponent(selected.id)}&view=${tab}`;
  }

  return (
    <div className={`tutor-page ${styles.page}`}>
      <header className="tutor-page-head">
        <div>
          <h1>Teaching library</h1>
          <p>Share learning files and review student uploads.</p>
        </div>
        <Link className={styles.textLink} href="/tutor/students">← My students</Link>
      </header>

      {selected ? (
        <>
          <section className={styles.selection} aria-label="Choose student and course">
            <form className={styles.picker} action="/tutor/materials" method="get">
              <label htmlFor="library-engagement">Student / course</label>
              <div className={styles.pickerControls}>
                <select key={selected.id} id="library-engagement" name="engagement" defaultValue={selected.id}>
                  {Array.from(studentGroups.entries()).map(([id, group]) => (
                    <optgroup key={id} label={studentName(group[0])}>
                      {group.map(item => (
                        <option key={item.id} value={item.id}>
                          {`${studentName(item)} — ${courseLabel(item)}`}
                        </option>
                      ))}
                    </optgroup>
                  ))}
                </select>
                <input type="hidden" name="view" value={view} />
                <button type="submit" className={styles.secondary}>Open</button>
              </div>
            </form>
            <Link className={styles.textLink} href={`/tutor/students/${selected.id}`}>Student workspace →</Link>
          </section>

          <section className={styles.library} aria-labelledby="library-title">
            <header className={styles.libraryHead}>
              <div>
                <h2 id="library-title">{studentName(selected)}</h2>
                <p>{courseLabel(selected)}</p>
              </div>
              <span className={styles.privateLabel}>Private to this tutoring workspace</span>
            </header>
            <nav className={styles.tabs} aria-label="File collections">
              <Link href={libraryUrl("teaching")} aria-current={view === "teaching" ? "page" : undefined}>
                Teaching files <span>{tutorMaterials.length}</span>
              </Link>
              <Link href={libraryUrl("uploads")} aria-current={view === "uploads" ? "page" : undefined}>
                Student uploads <span>{studentUploads.length}</span>
              </Link>
            </nav>
            <div className={styles.content} key={`${selected.id}:${view}`}>
              {view === "teaching" && (
                <details className={styles.upload}>
                  <summary className={styles.uploadToggle}>+ Upload material</summary>
                  <div className={styles.uploadBody}>
                    <p>Uploaded materials will be visible to this student.</p>
                    <LearningMaterialUploadForm
                      key={selected.id}
                      role="tutor"
                      endpoint="/api/tutor/materials"
                      engagementId={selected.id}
                      studentId={selected.student_id}
                      embedded
                    />
                  </div>
                </details>
              )}
              {selectedMaterials.length ? (
                <LearningMaterialsList
                  searchable
                  materials={selectedMaterials}
                  viewerRole="tutor"
                  timeZone={auth.tutor.timezone}
                  downloadBaseUrl="/api/tutor/materials"
                />
              ) : (
                <div className={styles.empty}>
                  <svg width="36" height="36" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round" aria-hidden="true">
                    <path d="M3 7a2 2 0 0 1 2-2h4l2 2h8a2 2 0 0 1 2 2v8a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z" />
                    <path d="M8 13h8" />
                  </svg>
                  <h3>{view === "uploads" ? "No student uploads" : "No teaching files yet"}</h3>
                  <p>{view === "uploads" ? "Files submitted by this student will appear here." : "Use Upload material to share notes, worksheets or datasets."}</p>
                </div>
              )}
            </div>
          </section>
        </>
      ) : (
        <section className={styles.library}>
          <div className={styles.empty}>
            <h2>No students assigned</h2>
            <p>Materials can be shared once you have a tutoring engagement.</p>
          </div>
        </section>
      )}
    </div>
  );
}
