import { progressSummary, completeResult, ratingChange } from "@/lib/student-progress-overview";
import { assignmentSummary, assignmentDeadline, canSubmitAssignment } from "@/lib/student-assignment-status";
import MatRegressionLab from "@/components/MatRegressionLab";
import MatLearningHierarchy, { MatLearningLesson, learningHref } from "@/components/MatLearningHierarchy";
import MatInferenceReader, { INFERENCE_COURSE_ID, inferenceLesson } from "@/components/MatInferenceReader";
import "../mat-focus-reader.css";
import { resolveProbabilitySectionKind, probabilitySectionLabel } from "@/lib/mat-probability-section-kind";
import AcademicCourseStudyVisual from "@/components/AcademicCourseStudyVisual";
import { formatProbabilitySection } from "@/lib/mat-probability-presentation";
import MatLessonCompleteButton from "@/components/MatLessonCompleteButton";
import { AcademicLessonVisual } from "@/components/AcademicProbabilityLab";
import { academicSectionKind } from "@/lib/mat-academic-format";
import { isVerifiedAdult } from "@/lib/safeguarding-access";
import { hasRecordingRelease } from "@/lib/recording-release";
import { scheduledWindow, selectStudentSchedule, type StudentScheduleRow } from "@/lib/student-session-overview";
import MatStudentNavigation from "@/components/MatStudentNavigation";
import { redirect } from "next/navigation";
import "../mat-lms.css";
import type { Metadata } from "next";
import { getStudentSession } from "@/lib/student-auth";
import { getAuthenticatedPortalStudent } from "@/lib/student-portal-auth";
import MatStudentAccount from "@/components/MatStudentAccount";

import LearningMaterialUploadForm from "@/components/LearningMaterialUploadForm";

import StudentReferralCard from "@/components/StudentReferralCard";

import LearningMaterialsList, {
  type LearningMaterialListItem,
} from "@/components/LearningMaterialsList";

import { createAdminClient } from "@/lib/supabase/admin";


import HomeworkAssignmentSubmission from "@/components/HomeworkAssignmentSubmission";
import SessionRequestForm from "@/components/SessionRequestForm";
import SessionChangeRequestForm from "@/components/SessionChangeRequestForm";
import StudentSupportForm from "@/components/StudentSupportForm";
import PortalTimeZoneControl from "@/components/PortalTimeZoneControl";
import StudentWelcomeGreeting from "@/components/StudentWelcomeGreeting";
import StudentLessonContinuityRecord from "@/components/StudentLessonContinuityRecord";
import StudentWeeklyJourney from "@/components/StudentWeeklyJourney";
import {
  DEFAULT_TIME_ZONE,
  formatDateTimeInTimeZone,
  isValidTimeZone,
} from "@/lib/time-zone";

import {
  getPortalCourseContext,
  safeExternalUrl,
} from "@/lib/student-portal";

import {
  referralUrlForStudentId,
} from "@/lib/referrals";

import {
  homeworkStatusLabels,
  progressStatusLabels,
  sessionStatusLabels,
} from "@/lib/delivery-data";

import AcademicMarkdown from "@/components/AcademicMarkdown";
import AcademicCodeConsole from "@/components/AcademicCodeConsoleDeferred";

import {
  isNewProgressReport,
  masteryLabel,
  riskLabel,
  topicMastery,
} from "@/lib/progress";


export const dynamic = "force-dynamic";
export const revalidate = 0;


export const metadata: Metadata = {
  title: "Learning portal",

  robots: {
    index: false,
    follow: false,
    nocache: true,
  },

  referrer: "no-referrer",
};


type Params = Promise<{
  token: string;
}>;

type SearchParams = Promise<{
  course?: string;
  view?: string;
  lesson?: string;
  academicCourse?: string;
  plans?: string;

  academicModule?: string;
}>;


/* ==========================================================================
   DATE HELPERS
   ========================================================================== */

function formatDate(
  value: string | null
) {
  if (!value) {
    return "Not set";
  }

  return new Intl.DateTimeFormat(
    "en-GB",
    {
      dateStyle: "medium",
    }
  ).format(
    new Date(value)
  );
}


function formatDateTime(
  value: string | null
) {
  if (!value) {
    return "Not scheduled";
  }

  return new Intl.DateTimeFormat(
    "en-GB",
    {
      dateStyle: "medium",
      timeStyle: "short",
      timeZone: "Europe/London",
    }
  ).format(
    new Date(value)
  );
}


/* ==========================================================================
   PROGRESS HELPERS
   ========================================================================== */

function progressScore(
  status: string
) {
  if (status === "mastered") {
    return 100;
  }

  if (status === "comfortable") {
    return 72;
  }

  if (status === "developing") {
    return 38;
  }

  return 0;
}


const onboardingSteps = [
  {
    key: "awaiting_intake",
    label: "Intake",
  },
  {
    key: "review",
    label: "Review",
  },
  {
    key: "ready",
    label: "Ready",
  },
  {
    key: "complete",
    label: "Complete",
  },
] as const;


function onboardingIndex(
  status: string | undefined
) {
  if (status === "complete") {
    return 3;
  }

  if (status === "ready") {
    return 2;
  }

  if (status === "review") {
    return 1;
  }

  return 0;
}


function supportStatusLabel(
  status: string
) {
  if (status === "in_progress") {
    return "In progress";
  }

  if (status === "resolved") {
    return "Resolved";
  }

  return "Received";
}


function supportCategoryLabel(
  category: string
) {
  if (category === "session_request") {
    return "Session request";
  }

  if (category === "lesson") {
    return "Lesson / topic";
  }

  if (category === "homework") {
    return "Homework";
  }

  if (category === "resource") {
    return "Learning resource";
  }

  if (category === "technical") {
    return "Technical issue";
  }

  return "General support";
}


/* ==========================================================================
   STUDENT PORTAL
   ========================================================================== */

export default async function StudentPortalPage({
  params,
  searchParams,
}: {
  params: Params;
  searchParams: SearchParams;
}) {
  const {
    token,
  } = await params;

  const query =
    await searchParams;

  const portalViews = [
    "dashboard", "courses",
    "lessons",
    "calendar",
    "assignments",
    "resources",
    "progress",
    "help",
  ] as const;

  type PortalView =
    (typeof portalViews)[number];

  const requestedViewRaw =
    String(
      query.view ||
      "dashboard"
    );

  const requestedView =
    requestedViewRaw === "timetable"
      ? "calendar"
      : requestedViewRaw === "files"
        ? "resources"
        : requestedViewRaw === "support"
          ? "help"
          : requestedViewRaw;

  const portalView: PortalView =
    portalViews.includes(
      requestedView as PortalView
    )
      ? requestedView as PortalView
      : "dashboard";

  if (portalView === "help") {
    const account = await getAuthenticatedPortalStudent(token);
    if (!account) {
      if (await getStudentSession()) redirect("/portal/open?view=help");
      redirect("/portal/login?expired=1");
    }
    return <MatStudentAccount student={account.student} token={token}/>;
  }

  const coursePart =
    query.course
      ? `&course=${encodeURIComponent(
          query.course
        )}`
      : "";

  const portalHref = (
    view: PortalView
  ) =>
    `/portal/${token}?view=${view}${coursePart}`;


  const context =
    await getPortalCourseContext(
      token,
      query.course || null,
    );


  /* ------------------------------------------------------------------------
     INVALID / EXPIRED PORTAL
     ------------------------------------------------------------------------ */

  if (!context) {
    if (await getStudentSession()) redirect("/portal/open");
    redirect("/portal/login?expired=1");
  }


  /* ------------------------------------------------------------------------
     PORTAL DATA
     ------------------------------------------------------------------------ */

  const {
    student,
    engagement,
    courses,
    plan,
    sessions,
    homework,
    resources,
    submissions,
    tutor,
    onboarding,
    supportRequests,
    progressReports,
  } = context;


  const selectedAcademicLessonId =
    typeof query.lesson === "string"
      ? query.lesson
      : null;


  /*
   * Every stored session remains UTC.
   * Student-facing dates are rendered
   * in the timezone the student selected.
   */
  const savedStudentTimeZone =
    onboarding?.timezone ||
    null;

  const studentFormatDateTime = (
    value: string | null,
  ) =>
    formatDateTimeInTimeZone(
      value,
      savedStudentTimeZone,
    );


  const studentTimeZone =
    isValidTimeZone(
      savedStudentTimeZone
    )
      ? savedStudentTimeZone
      : DEFAULT_TIME_ZONE;

  const portalDateTime = (
    value: string | null
  ) =>
    formatDateTimeInTimeZone(
      value,
      studentTimeZone
    );


  /*
   * Secure uploaded learning files.
   *
   * getPortalContext() has already validated the student's
   * private portal token before this query is reached.
   */
  let learningMaterialsUnavailable = false;
  let learningMaterials:
    LearningMaterialListItem[] =
      [];

  /*
   * MAT academic courses belong to the learner, not to a tutoring
   * engagement. They are intentionally loaded independently from
   * Physics / Statistics / other tutoring workspaces.
   */
  let portalTutoringSpaces: Array<{
    id: string;
    subject: string;
    title: string;
    status: string;
    tutor_id: string | null;
    tutorName: string | null;
  }> = [];

  const tutoringSpaceClient =
    createAdminClient();

  const {
    data: tutoringSpaceRows,
    error: tutoringSpaceError,
  } =
    await tutoringSpaceClient
      .from("tutoring_engagements")
      .select(
        "id,subject,title,status,tutor_id",
      )
      .eq("student_id", student.id)
      .in("status", [
        "active",
        "completed",
        "paused",
      ])
      .order("created_at", {
        ascending: false,
      });

  if (tutoringSpaceError) {
    console.error(
      "Could not load tutoring spaces:",
      tutoringSpaceError.message,
    );
  } else {
    const tutorIds = [
      ...new Set(
        (tutoringSpaceRows || [])
          .map((item) => item.tutor_id)
          .filter(
            (item): item is string =>
              Boolean(item),
          ),
      ),
    ];

    let tutorNames =
      new Map<string, string>();

    if (tutorIds.length) {
      const {
        data: tutorRows,
        error: tutorError,
      } =
        await tutoringSpaceClient
          .from("tutors")
          .select("id,name")
          .in("id", tutorIds);

      if (tutorError) {
        console.error(
          "Could not load tutoring-space tutors:",
          tutorError.message,
        );
      } else {
        tutorNames =
          new Map(
            (tutorRows || []).map(
              (item) => [
                item.id,
                item.name,
              ],
            ),
          );
      }
    }

    portalTutoringSpaces =
      (tutoringSpaceRows || []).map(
        (item) => ({
          ...item,
          tutorName: item.tutor_id
            ? tutorNames.get(
                item.tutor_id,
              ) || null
            : null,
        }),
      );
  }


  let overviewLearningUnavailable = false;
  let lessonContentUnavailable = false;
  let matCourseEnrollments: Array<{
    id: string;
    course_id: string;
    current_lesson_id: string | null;
    status: string;
  }> = [];

  let matAcademicCourses: Array<{
    id: string;
    code: string;
    title: string;
    academic_level: string | null;
  }> = [];

  let matCourseModules: Array<{
    id: string;
    course_id: string;
    module_key: string;
    title: string;
    sort_order: number;
  }> = [];

  let matCourseLessons: Array<{
    id: string;
    module_id: string;
    lesson_number: number;
    title: string;
    sort_order: number;
  }> = [];

  let completedMatLessonIds =
    new Set<string>();


  const learningOsClient =
    createAdminClient();

  const {
    data: learnerProfile,
    error: learnerProfileError,
  } =
    await learningOsClient
      .from("learner_profiles")
      .select("id")
      .eq("student_id", student.id)
      .maybeSingle();

  if (learnerProfileError) {
          overviewLearningUnavailable = true;
    console.error(
      "Could not load learner profile:",
      learnerProfileError.message,
    );
  }

  if (learnerProfile) {
    const {
      data: enrollmentRows,
      error: enrollmentError,
      count: enrollmentCount,
    } =
      await learningOsClient
        .from("learner_course_enrollments")
        .select("id,course_id,current_lesson_id,status", { count: "exact" })
        .eq("learner_id", learnerProfile.id)
        .in("status", [
          "assigned",
          "active",
          "paused",
          "completed",
        ])
        .order("assigned_at", {
          ascending: true,
        });

    if (!completeResult({data: enrollmentRows, count: enrollmentCount, error: enrollmentError})) {
          overviewLearningUnavailable = true;
      console.error(
        "Could not load MAT course enrollments:",
        enrollmentError?.message || "Incomplete result",
      );
    } else {
      matCourseEnrollments =
        enrollmentRows || [];
    }

    const matCourseIds =
      matCourseEnrollments.map(
        (item) => item.course_id,
      );

    if (matCourseIds.length) {
      const [
        academicCourseResult,
        academicModuleResult,
      ] = await Promise.all([
        learningOsClient
          .from("academic_courses")
          .select(
            "id,code,title,academic_level",
            { count: "exact" },
          )
          .in("id", matCourseIds)
          .eq("lifecycle_status", "published")
          .order("sort_order"),
        learningOsClient
          .from("academic_course_modules")
          .select(
            "id,course_id,module_key,title,sort_order",
            { count: "exact" },
          )
          .in("course_id", matCourseIds)
          .eq("lifecycle_status", "published")
          .order("sort_order"),
      ]);

      if (!completeResult(academicCourseResult)) {
          overviewLearningUnavailable = true;
        console.error(
          "Could not load MAT courses:",
          academicCourseResult.error?.message || "Incomplete result",
        );
      } else {
        matAcademicCourses =
          academicCourseResult.data || [];
      }

      if (!completeResult(academicModuleResult)) {
          overviewLearningUnavailable = true;
        console.error(
          "Could not load MAT course modules:",
          academicModuleResult.error?.message || "Incomplete result",
        );
      } else {
        matCourseModules =
          academicModuleResult.data || [];
      }

      // MAT_A02: fail closed when the parent course is not published.
      const publishedCourseIds = new Set(matAcademicCourses.map(course => course.id));
      matCourseEnrollments = matCourseEnrollments.filter(row => publishedCourseIds.has(row.course_id));
      matCourseModules = matCourseModules.filter(row => publishedCourseIds.has(row.course_id));
      const matModuleIds =
        matCourseModules.map(
          (item) => item.id,
        );

      if (matModuleIds.length) {
        const {
          data: lessonRows,
          error: lessonError,
          count: lessonCount,
        } =
          await learningOsClient
            .from("academic_lessons")
            .select(
              "id,module_id,lesson_number,title,sort_order",
              { count: "exact" },
            )
            .in("module_id", matModuleIds)
            .eq("lifecycle_status", "published")
            .order("lesson_number");

        if (!completeResult({data: lessonRows, count: lessonCount, error: lessonError})) {
          overviewLearningUnavailable = true;
          console.error(
            "Could not load MAT course lessons:",
            lessonError?.message || "Incomplete result",
          );
        } else {
          matCourseLessons =
            (lessonRows || []).map(
              (lesson) => ({
                id: lesson.id,
                module_id: lesson.module_id,
                lesson_number:
                  Number(lesson.lesson_number),
                title:
                  String(
                    lesson.title || "",
                  ).trim(),
                sort_order:
                  Number(
                    lesson.sort_order || 0,
                  ),
              }),
            );
        }
      }
    }
  }


  if (learnerProfile) {
    const {
      data: progressRows,
      error: progressError,
      count: progressCount,
    } =
      await learningOsClient
        .from("learner_lesson_progress")
        .select("lesson_id,course_id", { count: "exact" })
        .eq(
          "learner_id",
          learnerProfile.id,
        );

    if (!completeResult({data: progressRows, count: progressCount, error: progressError})) {
          overviewLearningUnavailable = true;
      console.error(
        "Could not load MAT lesson progress:",
        progressError?.message || "Incomplete result",
      );
    } else {
      completedMatLessonIds =
        new Set(
          (progressRows || []).filter(item => {
            const lesson = matCourseLessons.find(row => row.id === item.lesson_id);
            return !!lesson && matCourseModules.some(module => module.id === lesson.module_id && module.course_id === item.course_id);
          }).map(item => item.lesson_id),
        );
    }
  }


  let selectedAcademicLesson:
    | {
        id: string;
        module_id: string;
        lesson_number: number;
        title: string;
      }
    | null = null;

  let selectedAcademicLessonSections: Array<{
    id: string;
    lesson_id: string;
    title: string | null;
    body: string | null;
    sort_order: number;
    section_type?: string | null;
  }> = [];

  let selectedAcademicLessonExercises: Array<{
    id: string;
    lesson_id: string;
    section_id: string | null;
    title: string;
    instructions: string | null;
    allow_python: boolean;
    allow_r: boolean;
    default_language: "python" | "r";
    python_starter_code: string | null;
    r_starter_code: string | null;
    sort_order: number;
  }> = [];

  if (selectedAcademicLessonId && matCourseLessons.some(row => row.id === selectedAcademicLessonId)) {
    const lessonReaderClient =
      createAdminClient();

    const {
      data: lessonRow,
      error: lessonRowError,
    } =
      await lessonReaderClient
        .from("academic_lessons")
        .select(
          "id,module_id,lesson_number,title",
        )
        .eq("id", selectedAcademicLessonId)
        .eq("lifecycle_status", "published")
        .maybeSingle();

    if (lessonRowError) {
      lessonContentUnavailable = true;
      console.error(
        "Could not load academic lesson:",
        lessonRowError.message,
      );
    } else if (lessonRow) {
      const moduleBelongsToLearner =
        matCourseModules.some(
          (module) =>
            module.id === lessonRow.module_id,
        );

      if (moduleBelongsToLearner) {
        selectedAcademicLesson = {
          id: lessonRow.id,
          module_id: lessonRow.module_id,
          lesson_number:
            Number(lessonRow.lesson_number),
          title: String(
            lessonRow.title || "",
          ),
        };

        const {
          data: sectionRows,
          error: sectionError,
        } =
          await lessonReaderClient
            .from("academic_lesson_sections")
            .select(
              "id,lesson_id,title,body,sort_order,section_type",
            )
            .eq(
              "lesson_id",
              lessonRow.id,
            )
            .in("lifecycle_status", ["approved", "published"])
            .order("sort_order", {
              ascending: true,
            });

        if (sectionError) {
      lessonContentUnavailable = true;
          console.error(
            "Could not load academic lesson sections:",
            sectionError.message,
          );
        } else {
          selectedAcademicLessonSections =
            (sectionRows || []).map(
              (section) => ({
                section_type: section.section_type || null,
                id: section.id,
                lesson_id: section.lesson_id,
                title:
                  section.title || null,
                body:
                  section.body || null,
                sort_order:
                  Number(
                    section.sort_order || 0,
                  ),
              }),
            );
        }
      }
    }
  }



  if (selectedAcademicLesson) {
    const codingExerciseClient =
      createAdminClient();

    const {
      data: exerciseRows,
      error: exerciseError,
    } =
      await codingExerciseClient
        .from("academic_code_exercises")
        .select(
          "id,lesson_id,section_id,title,instructions,allow_python,allow_r,default_language,python_starter_code,r_starter_code,sort_order",
        )
        .eq(
          "lesson_id",
          selectedAcademicLesson.id,
        )
        .in("lifecycle_status", ["approved", "published"])
        .order("sort_order", {
          ascending: true,
        });

    if (exerciseError) {
      lessonContentUnavailable = true;
      console.error(
        "Could not load academic coding exercises:",
        exerciseError.message,
      );
    } else {
      selectedAcademicLessonExercises =
        (exerciseRows || []).filter(exercise => !exercise.section_id || selectedAcademicLessonSections.some(section => section.id === exercise.section_id)).map(
          (exercise) => ({
            id: exercise.id,
            lesson_id:
              exercise.lesson_id,
            section_id:
              exercise.section_id || null,
            title:
              String(
                exercise.title || "",
              ),
            instructions:
              exercise.instructions ||
              null,
            allow_python:
              Boolean(
                exercise.allow_python,
              ),
            allow_r:
              Boolean(
                exercise.allow_r,
              ),
            default_language:
              exercise.default_language ===
              "r"
                ? "r"
                : "python",
            python_starter_code:
              exercise.python_starter_code ||
              null,
            r_starter_code:
              exercise.r_starter_code ||
              null,
            sort_order:
              Number(
                exercise.sort_order || 0,
              ),
          }),
        );
    }
  }

  const matModuleById =
    new Map(
      matCourseModules.map(
        (module) => [
          module.id,
          module,
        ],
      ),
    );


  function orderedLessonsForCourse(
    courseId: string,
  ) {
    const modules =
      matCourseModules
        .filter(
          (module) =>
            module.course_id ===
            courseId,
        )
        .sort(
          (a, b) =>
            a.sort_order -
            b.sort_order || a.id.localeCompare(b.id),
        );

    const moduleOrder =
      new Map(
        modules.map(
          (module, index) => [
            module.id,
            index,
          ],
        ),
      );

    return matCourseLessons
      .filter(
        (lesson) =>
          moduleOrder.has(
            lesson.module_id,
          ),
      )
      .sort(
        (a, b) =>
          (
            moduleOrder.get(
              a.module_id,
            ) ?? 0
          ) -
            (
              moduleOrder.get(
                b.module_id,
              ) ?? 0
            ) ||
          a.sort_order -
            b.sort_order ||
          a.lesson_number -
            b.lesson_number || a.id.localeCompare(b.id),
      );
  }


  // Resume only unfinished lessons in an active/assigned enrolment.
  // All candidates are drawn from the existing learner-scoped course data.
  function resumeForCourse(courseId: string) {
    const enrollment = matCourseEnrollments.find(item => item.course_id === courseId && ["active", "assigned", "completed"].includes(item.status));
    if (!enrollment) return null;
    const unfinished = orderedLessonsForCourse(courseId).filter(lesson => !completedMatLessonIds.has(lesson.id));
    return unfinished.find(lesson => lesson.id === enrollment.current_lesson_id) || unfinished[0] || null;
  }

  const resumeCandidates = matAcademicCourses.flatMap(course => {
    const lesson = resumeForCourse(course.id);
    return lesson ? [{ course, lesson }] : [];
  });
  // Prefer a course already in progress over a newly assigned one.
  const resume = resumeCandidates.find(item => orderedLessonsForCourse(item.course.id).some(lesson => completedMatLessonIds.has(lesson.id))) || resumeCandidates[0];
  const continueCourse = resume?.course;
  const continueLesson = resume?.lesson;
  const continueLessons = continueCourse ? orderedLessonsForCourse(continueCourse.id) : [];
  const continueDone = continueLessons.filter(lesson => completedMatLessonIds.has(lesson.id)).length;
  const courseOutlineHref = (courseId: string) => `${portalHref("courses")}&academicCourse=${encodeURIComponent(courseId)}`;
  const lessonHref = (lessonId: string) => `${portalHref("courses")}&lesson=${encodeURIComponent(lessonId)}`;

  const selectedAcademicModule =
    selectedAcademicLesson
      ? matModuleById.get(
          selectedAcademicLesson.module_id,
        ) || null
      : null;


  const selectedAcademicCourse =
    selectedAcademicModule
      ? matAcademicCourses.find(
          (course) =>
            course.id ===
            selectedAcademicModule.course_id,
        ) || null
      : null;


  const selectedCourseLessons =
    selectedAcademicCourse
      ? orderedLessonsForCourse(
          selectedAcademicCourse.id,
        )
      : [];


  const selectedLessonIndex =
    selectedAcademicLesson
      ? selectedCourseLessons.findIndex(
          (lesson) =>
            lesson.id ===
            selectedAcademicLesson.id,
        )
      : -1;


  const previousAcademicLesson =
    selectedLessonIndex > 0
      ? selectedCourseLessons[
          selectedLessonIndex - 1
        ]
      : null;


  const nextAcademicLesson =
    selectedLessonIndex >= 0
      ? selectedCourseLessons[
          selectedLessonIndex + 1
        ] || null
      : null;


  const selectedEnrollmentPaused = matCourseEnrollments.some(row => row.course_id === selectedAcademicCourse?.id && row.status === "paused");

  const selectedLessonCompleted =
    selectedAcademicLesson
      ? completedMatLessonIds.has(
          selectedAcademicLesson.id,
        )
      : false;


  if (engagement) {
    const materialClient =
      createAdminClient();

    const {
      data:
        learningMaterialData,
      error:
        learningMaterialError,
    } =
      await materialClient
        .from(
          "learning_materials",
        )
        .select(
          "id,created_at,title,description,category,uploaded_by_role,original_filename,mime_type,size_bytes,session_id,homework_id",
        )
        .eq(
          "student_id",
          student.id,
        )
        .eq(
          "engagement_id",
          engagement.id,
        )
        .eq(
          "visible_to_student",
          true,
        )
        .eq(
          "status",
          "active",
        )
        .order(
          "created_at",
          {
            ascending: false,
          },
        );

    if (learningMaterialError) {
      learningMaterialsUnavailable = true;
      console.error(
        "Could not load portal learning materials:",
        learningMaterialError.message,
      );
    } else {
      learningMaterials =
        (
          learningMaterialData ||
          []
        ) as LearningMaterialListItem[];
    }
  }

  const assignmentMaterialByHomework =
    new Map<
      string,
      LearningMaterialListItem[]
    >();

  const generalLearningMaterials:
    LearningMaterialListItem[] = [];

  for (
    const rawMaterial
    of learningMaterials
  ) {
    const material =
      rawMaterial as
        LearningMaterialListItem & {
          homework_id?:
            string | null;
        };

    if (
      material.homework_id
    ) {
      const existing =
        assignmentMaterialByHomework.get(
          material.homework_id,
        ) || [];

      existing.push(
        rawMaterial,
      );

      assignmentMaterialByHomework.set(
        material.homework_id,
        existing,
      );
    } else {
      generalLearningMaterials.push(
        rawMaterial,
      );
    }
  }



  const tutorSharedMaterials =
    generalLearningMaterials.filter(
      (item) =>
        item.uploaded_by_role !==
        "student",
    );

  const studentSharedMaterials =
    generalLearningMaterials.filter(
      (item) =>
        item.uploaded_by_role ===
        "student",
    );



  const now =
    Date.now();


  const upcomingSessions = selectStudentSchedule(sessions, engagement ? [engagement.id] : [], now);

  // Scope the overview to active engagements from the authenticated portal context.
  // Never accept a requested course ID as authority for a database query.
  let allSessionsUnavailable = false;
  let allUpcomingSessions: StudentScheduleRow[] = [];
  const scheduleCourseIds = courses.map(course => course.id);
  if ((portalView === "dashboard" || portalView === "calendar") && scheduleCourseIds.length) {
    try {
      const { data, error, count } = await createAdminClient()
        .from("tutoring_sessions")
        .select("id,engagement_id,status,scheduled_for,duration_minutes,topic", { count: "exact" })
        .in("engagement_id", scheduleCourseIds)
        .eq("status", "planned")
        .order("scheduled_for", { ascending: true })
        .order("id", { ascending: true })
        .limit(1000);
      if (error || !data || count !== data.length) allSessionsUnavailable = true;
      else allUpcomingSessions = selectStudentSchedule(data as StudentScheduleRow[], scheduleCourseIds, now);
    } catch {
      allSessionsUnavailable = true;
    }
  }

  const allSessionsOverview = (compact: boolean) => (
    <section className="mat-all-sessions" aria-label="All active tutoring subjects">
      <div className="portal-simple-section-head"><div><h2>Across your tutoring subjects</h2><p>All active subjects · {studentTimeZone}</p></div></div>
      {allSessionsUnavailable ? <p role="status">Your combined schedule is temporarily unavailable. Please refresh or use the subject-specific session controls.</p> : !allUpcomingSessions.length ? <p>No current or upcoming sessions across active subjects.</p> : (
        <div className="mat-all-sessions-list">
          {allUpcomingSessions.slice(0, compact ? 3 : 50).map(item => {
            const subject = courses.find(course => course.id === item.engagement_id);
            return <article key={item.id}><div><span>{subject?.subject || "Tutoring"} · {scheduledWindow(item, now) === "current" ? "Scheduled session window" : "Upcoming"}</span><strong>{item.topic}</strong><small>{studentFormatDateTime(item.scheduled_for)} · {item.duration_minutes} min</small></div><a href={`/portal/${encodeURIComponent(token)}?view=calendar&course=${encodeURIComponent(item.engagement_id)}#calendar`}>Open subject sessions →</a></article>;
          })}
        </div>
      )}
      {!allSessionsUnavailable && allUpcomingSessions.length > (compact ? 3 : 50) && <p>{allUpcomingSessions.length} current or upcoming sessions in total. {compact ? <a href={portalHref("calendar")}>View full session overview →</a> : "Use the subject selector to see additional bookings."}</p>}
    </section>
  );

  const completedSessions =
    sessions
      .filter(
        (item) =>
          item.status === "completed"
      )
      .sort(
        (a, b) =>
          new Date(
            b.completed_at ||
              b.scheduled_for ||
              0
          ).getTime() -
          new Date(
            a.completed_at ||
              a.scheduled_for ||
              0
          ).getTime()
      );


  let overviewRecordingsUnavailable = false;
  const recordingBySession = new Map<
    string,
    Array<{
      id: string;
      file_type: string | null;
      file_extension: string | null;
      file_size_bytes: number | null;
    }>
  >();

  const completedSessionIds =
    completedSessions.map((item) => item.id);

  const recordingAccessVerified = completedSessionIds.length > 0 && await isVerifiedAdult(createAdminClient(), student.id);
  if (completedSessionIds.length && !recordingAccessVerified) overviewRecordingsUnavailable = true;
  if (recordingAccessVerified) {
    const { data: recordingRows, error: recordingError, count: recordingCount } =
      await createAdminClient()
        .from("session_recordings")
        .select(
          "id,session_id,file_type,file_extension,file_size_bytes,release_student_id,release_reviewed_by,release_reviewed_at", { count: "exact" }
        )
        .in("session_id", completedSessionIds)
        .eq("student_visible", true)
        .eq("release_student_id", student.id)
        .eq("status", "completed")
        .in("file_type", [
          "MP4",
          "M4A",
          "VTT",
          "TRANSCRIPT",
        ])
        .order("created_at", {
          ascending: true,
        });

    if (recordingError || recordingCount !== (recordingRows || []).length) {
      overviewRecordingsUnavailable = true;
      console.error(
        "Could not load student-visible lesson recordings:",
        recordingError
      );
    }

    for (const recording of overviewRecordingsUnavailable ? [] : (recordingRows || [])) {
      if (!hasRecordingRelease(recording, "student", student.id)) continue;
      const sessionId =
        String(recording.session_id || "");

      if (!sessionId) {
        continue;
      }

      const existing =
        recordingBySession.get(sessionId) || [];

      existing.push({
        id: recording.id,
        file_type: recording.file_type,
        file_extension: recording.file_extension,
        file_size_bytes: recording.file_size_bytes,
      });

      recordingBySession.set(
        sessionId,
        existing
      );
    }
  }
  // Prioritise work awaiting submission, then show other unfinished work.
  // Sort a copy: existing homework records and status values are unchanged.
  const orderedHomework = [...homework].sort((a, b) => {
    const rank = (status: string) => status === "assigned" ? 0 : status === "reviewed" ? 1 : status === "submitted" ? 2 : 3;
    return rank(a.status) - rank(b.status) ||
      (a.due_date || "9999-12-31").localeCompare(b.due_date || "9999-12-31");
  });
  const assignmentCounts = assignmentSummary(orderedHomework);
  const assignmentToday = new Intl.DateTimeFormat("en-CA", { timeZone: studentTimeZone, year: "numeric", month: "2-digit", day: "2-digit" }).formatToParts(new Date());
  const todayKey = ["year", "month", "day"].map(part => assignmentToday.find(item => item.type === part)?.value || "").join("-");
  const nextAssignment = orderedHomework.find(item => item.status === "assigned");
  const selectedSpaceName = engagement?.subject || "Tutoring";


  const averageProgress =
    plan.length
      ? Math.round(
          plan.reduce(
            (
              sum,
              item
            ) =>
              sum +
              progressScore(
                item.progress_status
              ),
            0
          ) /
            plan.length
        )
      : 0;


  const mastered =
    plan.filter(
      (item) =>
        item.progress_status ===
        "mastered"
    ).length;


  const nextPlanItem =
    plan.find(
      (item) =>
        item.progress_status !==
        "mastered"
    ) || null;


  const learningPlanStages = [
    {
      status: "needs_work" as const,
      title: "Needs work",
      description:
        "Topics that need focused practice and tutor support.",
    },
    {
      status: "developing" as const,
      title: "Developing",
      description:
        "Skills you are actively building and consolidating.",
    },
    {
      status: "comfortable" as const,
      title: "Comfortable",
      description:
        "Topics you can handle with growing independence.",
    },
    {
      status: "mastered" as const,
      title: "Mastered",
      description:
        "Topics where your learning record shows strong progress.",
    },
  ].map(
    (stage) => ({
      ...stage,
      items: plan.filter(
        (item) =>
          item.progress_status ===
          stage.status
      ),
    })
  );


  const understandingTrendSessions =
    completedSessions
      .filter(
        (item) => {
          const rating =
            Number(
              item.understanding_rating
            );

          return (
            Number.isFinite(rating) &&
            rating >= 1 &&
            rating <= 5
          );
        }
      )
      .slice(0, 6)
      .reverse();


  const understandingTrendLabel =
    understandingTrendSessions.length < 2
      ? "Building history"
      : (() => {
          const first =
            Number(
              understandingTrendSessions[0]
                ?.understanding_rating
            );

          const last =
            Number(
              understandingTrendSessions[
                understandingTrendSessions.length - 1
              ]?.understanding_rating
            );

          return ratingChange(first, last);
        })();


  const masteredMilestones =
    plan
      .filter(
        (item) =>
          item.progress_status ===
          "mastered"
      )
      .sort(
        (a, b) =>
          new Date(
            b.last_assessed_at || 0
          ).getTime() -
          new Date(
            a.last_assessed_at || 0
          ).getTime()
      )
      .slice(0, 6);


  const submissionByHomework =
    Object.fromEntries(
      submissions.map(
        (item) => [
          item.homework_id,
          item,
        ]
      )
    );


  const nextSession =
    upcomingSessions[0] ||
    null;


  const courseSupportRequests =
    (supportRequests || [])
      .filter(
        (item: any) =>
          !engagement ||
          !item.engagement_id ||
          item.engagement_id ===
            engagement.id
      );


  const activeSupportRequests =
    courseSupportRequests.filter(
      (item: any) =>
        item.status !== "resolved"
    ).length;


  const nextMeetingUrl =
    safeExternalUrl(
      nextSession?.meeting_url
    );


  const currentOnboardingIndex =
    onboardingIndex(
      onboarding?.status
    );


  const latestProgressReport =
    progressReports[0] ||
    null;


  const latestProgressIsNew =
    Boolean(
      latestProgressReport &&
      isNewProgressReport(
        latestProgressReport,
      ),
    );


  /* ==========================================================================
     PAGE
     ========================================================================== */

  return (
    <div className="student-portal-shell mat-lms">
      <a className="mat-student-skip" href="#overview">Skip to learning workspace</a>

      {/* ====================================================================
          TOP BAR
         ==================================================================== */}

      <header className="portal-topbar">

        <a
          href="/"
          className="portal-brand"
        >
          <strong>
            My Academic Tutor
          </strong>

          <span>
            Learning workspace
          </span>
        </a>


        <MatStudentNavigation token={token} courseId={engagement?.id} active={portalView} />

        <div className="portal-topbar-meta">
          <span>
            Signed in as
          </span>

          <strong>
            {student.name}
          </strong>

          <form method="post" action="/portal/logout" className="portal-signout"><button type="submit" className="mat-student-signout-button">Sign out</button></form>
        </div>

      </header>


      <div
        className={`portal-page portal-view-${portalView}`}
        id="overview"
        tabIndex={-1}
      >

        {portalView !== "courses" && engagement && (
          <div className="mat-lms-context">
            <div>
              <span className="portal-kicker">Selected tutoring subject</span>
              <strong>{selectedSpaceName}</strong>
            </div>
            {portalTutoringSpaces.length > 1 && (
              <details className="mat-lms-space-picker">
                <summary>Switch subject</summary>
                <div>
                  {portalTutoringSpaces.map((space) => (
                    <a key={space.id}
                      aria-current={space.id === engagement?.id ? "true" : undefined}
                      href={`/portal/${encodeURIComponent(token)}?view=${portalView}&course=${encodeURIComponent(space.id)}`}>
                      {space.subject} · {space.tutorName || "Tutor being arranged"}
                    </a>
                  ))}
                </div>
              </details>
            )}
          </div>
        )}

        {portalView === "dashboard" && (
          <>
            <section className="portal-simple-welcome">
              <div>
                <span className="portal-kicker">
                  Learning portal
                </span>

                <StudentWelcomeGreeting
                  name={student.name}
                  animate={false}
                />

                <p>
                  Your next learning step, tutoring sessions and assignments.
                </p>
              </div>

              <div className="portal-simple-time">
                <PortalTimeZoneControl
                  token={token}
                  initialTimeZone={studentTimeZone}
                />
              </div>
            </section>


            {overviewLearningUnavailable && <div className="mat-a05-notice" role="status">
              <strong>Learning information is temporarily incomplete.</strong>
              <p>Refresh before relying on course progress or the next lesson. Your saved records have not been changed.</p>
            </div>}
            {!overviewLearningUnavailable && continueCourse && continueLesson && (
              <section className="mat-resume-feature" aria-labelledby="mat-resume-title">
                <div className="mat-resume-copy">
                  <span className="mat-resume-label">{continueDone ? "Continue learning" : "Ready to begin"}</span>
                  <h2 id="mat-resume-title">{continueCourse.title}</h2>
                  <p>Next unfinished lesson: {continueLesson.title}</p>
                  <div className="mat-resume-actions">
                    <a className="mat-resume-primary" href={lessonHref(continueLesson.id)}>{continueDone ? "Resume lesson" : "Start lesson"} <span aria-hidden="true">→</span></a>
                    <a href={courseOutlineHref(continueCourse.id)}>View curriculum</a>
                  </div>
                </div>
                <div className="mat-resume-progress">
                  <strong>{Math.round(100 * continueDone / continueLessons.length)}%</strong>
                  <span>{continueDone} of {continueLessons.length} lessons complete</span>
                  <progress value={continueDone} max={continueLessons.length} aria-label="Course completion" />
                </div>
              </section>
            )}

            {courses.length > 0 && allSessionsOverview(true)}
            {engagement && <section className="portal-simple-section portal-simple-upcoming">
              <div className="portal-simple-section-head"><div><h2>Upcoming and outstanding</h2><p>For {selectedSpaceName} · subject-specific assignments, recordings and session controls.</p></div></div>
              <div className="portal-simple-upcoming-grid mat-student-priorities">
                <article>
                  <span>Next session</span>
                  <strong>{nextSession?.topic || "No session booked"}</strong>
                  {nextSession && <p>{portalDateTime(nextSession.scheduled_for)} · {nextSession.duration_minutes} min</p>}
                  <div className="mat-student-actions">
                    {nextMeetingUrl && <a className="mat-student-primary" href={nextMeetingUrl} target="_blank" rel="noopener noreferrer">Join session</a>}
                    <a href={portalHref("calendar")}>{nextSession ? "View sessions" : "Request a session"} →</a>
                  </div>
                </article>
                <article>
                  <span>Assignments</span>
                  <strong>{nextAssignment?.title || "No new assignments"}</strong>
                  {nextAssignment?.due_date && <p>Due {formatDate(nextAssignment.due_date)}</p>}
                  <p>{assignmentCounts.assigned} awaiting work · {assignmentCounts.submitted} submitted · {assignmentCounts.reviewed} reviewed</p>
                  <div className="mat-student-actions"><a href={`${portalHref("assignments")}${nextAssignment ? `#assignment-${encodeURIComponent(nextAssignment.id)}` : ""}`}>{nextAssignment ? "Open assignment" : "View assignments"} →</a></div>
                </article>
                <article>
                  <span>Recordings</span>
                  <strong>{overviewRecordingsUnavailable ? "Recording information unavailable" : `${recordingBySession.size} ${recordingBySession.size === 1 ? "session" : "sessions"} with media`}</strong>
                  <p>Watch recordings or read transcripts.</p>
                  <div className="mat-student-actions"><a href={`/portal/${encodeURIComponent(token)}/recordings?course=${encodeURIComponent(engagement.id)}`}>Open recordings →</a></div>
                </article>
              </div>
            </section>}




            <section className="portal-simple-section">
              <div className="portal-simple-section-head">
                <div>
                  <h2>
                    Your courses
                  </h2>
                </div>

                {matCourseEnrollments.length > 0 && (
                  <a
                    href={portalHref("courses")}
                    className="portal-simple-section-link"
                  >
                    View all courses →
                  </a>
                )}
              </div>

              {overviewLearningUnavailable ? (
                <div className="portal-simple-empty"><strong>Course summary temporarily unavailable</strong><p>Please refresh to load your course information.</p></div>
              ) : matCourseEnrollments.length ? (
                <div className="portal-home-course-grid">
                  {matCourseEnrollments.map(
                    (enrollment) => {
                      const course =
                        matAcademicCourses.find(
                          (item) =>
                            item.id === enrollment.course_id,
                        );

                      if (!course) {
                        return null;
                      }

                      const modules =
                        matCourseModules.filter(
                          (item) =>
                            item.course_id === course.id,
                        );

                      const moduleIds =
                        new Set(
                          modules.map(
                            (item) => item.id,
                          ),
                        );

                      const lessons =
                        matCourseLessons.filter(
                          (item) =>
                            moduleIds.has(item.module_id),
                        );

                      const done = lessons.filter((lesson) => completedMatLessonIds.has(lesson.id)).length;
                      const percent = lessons.length ? Math.round(100 * done / lessons.length) : 0;

                      const resumeLesson = resumeForCourse(course.id);
                      return (
                        <article key={enrollment.id} className="portal-home-course-card mat-course-summary-card">
                          <span className="portal-simple-course-code">
                            {course.code}
                          </span>

                          <h3>
                            {course.title}
                          </h3>

                          <p>
                            {modules.length} modules ·{" "}
                            {lessons.length} lessons
                          </p>

                          <div className="mat-lms-progress-caption"><span>{done} of {lessons.length} lessons complete</span><strong>{percent}%</strong></div>
                          <progress className="mat-lms-progress" value={done} max={Math.max(1, lessons.length)} aria-label={`${course.title} completion`} />
                          <div className="mat-course-card-actions">
                            {resumeLesson && <a className="mat-course-primary" href={lessonHref(resumeLesson.id)}>{done ? "Resume lesson" : "Start lesson"}</a>}
                            <a href={courseOutlineHref(course.id)}>{lessons.length > 0 && done === lessons.length ? "Review curriculum" : "View curriculum"} <span aria-hidden="true">→</span></a>
                          </div>
                        </article>
                      );
                    },
                  )}
                </div>
              ) : (
                <div className="portal-simple-empty">
                  <strong>
                    No courses assigned yet
                  </strong>

                  <p>
                    Your MAT courses will appear here.
                  </p>
                </div>
              )}
            </section>


            <section className="portal-simple-section">
              <div className="portal-simple-section-head">
                <div>
                  <h2>
                    Your tutoring subjects
                  </h2>

                  <p>
                    Sessions and assignments from your one-to-one tutoring.
                  </p>
                </div>
              </div>

              {tutoringSpaceError ? (
                <div className="portal-simple-empty" role="status"><strong>Tutoring subjects temporarily unavailable</strong><p>Please refresh to load your subjects.</p></div>
              ) : portalTutoringSpaces.length ? (
                <div className="portal-simple-tutoring-grid">
                  {portalTutoringSpaces.map((course) => (
                    <article
                      className="portal-simple-tutoring-card"
                      key={course.id}
                    >
                      <div className="portal-simple-tutoring-icon">
                        {course.subject
                          .trim()
                          .slice(0, 2)
                          .toUpperCase()}
                      </div>

                      <div>
                        <h3>
                          {course.subject}
                        </h3>

                        <p>
                          {course.tutorName
                            ? `Tutor: ${course.tutorName}`
                            : "Tutor being arranged"}
                        </p>

                        {course.status !== "active" && (
                          <small className="portal-simple-tutoring-state">
                            {course.status}
                          </small>
                        )}
                      </div>

                      <div className="portal-simple-card-actions">
                        <a
                          href={`/portal/${encodeURIComponent(
                            token,
                          )}?view=calendar&course=${encodeURIComponent(
                            course.id,
                          )}`}
                        >
                          Sessions
                        </a>

                        <a
                          href={`/portal/${encodeURIComponent(
                            token,
                          )}?view=assignments&course=${encodeURIComponent(
                            course.id,
                          )}`}
                        >
                          Assignments
                        </a>
                        <a href={`/portal/${encodeURIComponent(token)}?view=resources&course=${encodeURIComponent(course.id)}`}>Library</a>
                        <a href={`/portal/${encodeURIComponent(token)}?view=progress&course=${encodeURIComponent(course.id)}`}>Progress</a>
                      </div>
                    </article>
                  ))}
                </div>
              ) : (
                <div className="portal-simple-empty">
                  <strong>
                    No tutoring subjects yet
                  </strong>

                  <p>
                    Your subjects will appear here once tutoring is arranged.
                  </p>
                </div>
              )}
            </section>



          </>
        )}


        {portalView === "courses" && (
          <section className="portal-courses-view">
            {overviewLearningUnavailable || lessonContentUnavailable ? (
              <div className="mat-a05-notice" role="status"><strong>Learning workspace temporarily unavailable</strong><p>Some learning records or lesson materials could not be loaded. Please try again. Progress has not been changed.</p><a href={selectedAcademicLessonId ? lessonHref(selectedAcademicLessonId) : portalHref("courses")}>Try again</a></div>
            ) : query.lesson && !selectedAcademicLesson ? (
              <div className="mat-a05-notice" role="status"><strong>Lesson unavailable</strong><p>This lesson is not available in your assigned courses. Choose an available lesson from your curriculum.</p><a href={portalHref("courses")}>My learning</a></div>
            ) : query.lesson && selectedAcademicLesson ? (
 <MatLearningLesson homeHref={`/portal/${encodeURIComponent(token)}?view=courses`} courseId={matCourseModules.find(m=>m.id===selectedAcademicLesson.module_id)?.course_id || selectedAcademicCourse?.id} courseTitle={selectedAcademicCourse?.title} moduleId={selectedAcademicLesson.module_id} moduleTitle={selectedAcademicModule?.title} position={selectedLessonIndex+1} total={selectedCourseLessons.length} previous={previousAcademicLesson?{href:lessonHref(previousAcademicLesson.id),title:previousAcademicLesson.title}:undefined} next={nextAcademicLesson?{href:lessonHref(nextAcademicLesson.id),title:nextAcademicLesson.title}:undefined}>
 {(
 selectedAcademicCourse?.id === INFERENCE_COURSE_ID && inferenceLesson(selectedAcademicLesson.id) ? (
   <MatInferenceReader
                assessmentHref={`/portal/${encodeURIComponent(token)}/inference-assessments`}
     key={selectedAcademicLesson.id}
     lessonId={selectedAcademicLesson.id}
     sections={selectedAcademicLessonSections}
     courseTitle={selectedAcademicCourse.title}
     moduleTitle={selectedAcademicModule?.title}
     position={selectedLessonIndex + 1}
     total={selectedCourseLessons.length}
     done={selectedCourseLessons.filter(lesson => completedMatLessonIds.has(lesson.id)).length}
     completed={selectedLessonCompleted}
     homeHref={learningHref(`/portal/${encodeURIComponent(token)}?view=courses`, matCourseModules.find(m=>m.id===selectedAcademicLesson.module_id)?.course_id || selectedAcademicCourse?.id, selectedAcademicLesson.module_id)}
     curriculum={<>{matCourseModules.filter(module => module.course_id === selectedAcademicCourse.id).sort((a,b)=>a.sort_order-b.sort_order).map(module => (
       <details key={module.id} open={module.id === selectedAcademicModule?.id}>
         <summary>{module.module_key} · {module.title}</summary>
         {selectedCourseLessons.filter(lesson => lesson.module_id === module.id).map(lesson => (
           <a key={lesson.id} href={`/portal/${encodeURIComponent(token)}?view=courses&lesson=${encodeURIComponent(lesson.id)}`} aria-current={lesson.id === selectedAcademicLesson.id ? "page" : undefined}>
             <span aria-hidden="true">{completedMatLessonIds.has(lesson.id)?"✓":lesson.lesson_number}</span><span>{lesson.title}{completedMatLessonIds.has(lesson.id)&&<span className="mat-lms-sr-only"> Completed</span>}</span>
           </a>
         ))}
       </details>
     ))}</>}
     footer={<nav className="portal-lesson-navigation" aria-label="Lesson navigation">
       <div>{previousAcademicLesson?<a href={`/portal/${encodeURIComponent(token)}?view=courses&lesson=${encodeURIComponent(previousAcademicLesson.id)}`}>← Previous</a>:<span/>}</div>
       <div className="portal-lesson-completion">{selectedLessonCompleted?<span className="is-complete">✓ Completed</span>:selectedEnrollmentPaused?<span>Course paused</span>:<MatLessonCompleteButton key={selectedAcademicLesson.id} endpoint={`/api/portal/${encodeURIComponent(token)}/courses/lessons/${encodeURIComponent(selectedAcademicLesson.id)}/complete`}/>}</div>
       <div>{nextAcademicLesson?<a href={`/portal/${encodeURIComponent(token)}?view=courses&lesson=${encodeURIComponent(nextAcademicLesson.id)}`}>Next →</a>:<a href={learningHref(`/portal/${encodeURIComponent(token)}?view=courses`, matCourseModules.find(m=>m.id===selectedAcademicLesson.module_id)?.course_id || selectedAcademicCourse?.id, selectedAcademicLesson.module_id)}>Back to module →</a>}</div>
     </nav>}
   />
 ) : (
              <div className="mat-focus-reader">
                <details className="mat-reader-course-menu">
                  <summary>Browse lessons</summary>
                  <nav className="mat-reader-course-navigation" aria-label="Course curriculum">
                  <h2>{selectedAcademicCourse?.title || "Course outline"}</h2>
                  {selectedCourseLessons.length > 0 && <div className="mat-outline-progress">
                    <span>{selectedCourseLessons.filter(lesson => completedMatLessonIds.has(lesson.id)).length} of {selectedCourseLessons.length} lessons complete</span>
                    <progress className="mat-lms-progress" value={selectedCourseLessons.filter(lesson => completedMatLessonIds.has(lesson.id)).length} max={selectedCourseLessons.length} aria-label="Course completion" />
                  </div>}
                  {selectedAcademicCourse && matCourseModules.filter((module) => module.course_id === selectedAcademicCourse.id).map((module) => (
                    <details key={module.id} open={module.id === selectedAcademicModule?.id}>
                      <summary>{module.module_key} · {module.title}</summary>
                      {selectedCourseLessons.filter((lesson) => lesson.module_id === module.id).map((lesson) => (
                        <a key={lesson.id} aria-current={lesson.id === selectedAcademicLesson?.id ? "page" : undefined}
                           href={`${portalHref("courses")}&lesson=${encodeURIComponent(lesson.id)}`}>
                          <span aria-hidden="true">{completedMatLessonIds.has(lesson.id) ? "✓" : lesson.lesson_number}</span>
                          {lesson.title}
                          {completedMatLessonIds.has(lesson.id) && <span className="mat-lms-sr-only">Completed</span>}
                        </a>
                      ))}
                    </details>
                  ))}
                </nav>
                </details>
              <div className="portal-lesson-reader mat-flagship-reader">
                <a
                  className="portal-lesson-back"
                  href={learningHref(`/portal/${encodeURIComponent(token)}?view=courses`, matCourseModules.find(m=>m.id===selectedAcademicLesson.module_id)?.course_id || selectedAcademicCourse?.id, selectedAcademicLesson.module_id)}>← Back to module</a>

                <header className="portal-lesson-reader-header">
                  <span className="portal-kicker">
                    {selectedAcademicModule?.title || "Lesson"}
                  </span>

                  <h1>
                    {selectedAcademicLesson.title}
                  </h1>
                  <div className="mat-lesson-position">
                    <span>{selectedLessonIndex >= 0 ? `Lesson ${selectedLessonIndex + 1} of ${selectedCourseLessons.length}` : `Lesson ${selectedAcademicLesson.lesson_number}`}</span>
                    <span className={selectedLessonCompleted ? "mat-lesson-status is-done" : "mat-lesson-status"}>{selectedLessonCompleted ? "Completed" : "Not completed"}</span>
                  </div>
                </header>

                {selectedAcademicLessonSections.filter(section => section.title).length > 1 && (
                  <details className="mat-lesson-contents">
                    <summary>In this lesson</summary>
                    <nav aria-label="Lesson sections">
                      {selectedAcademicLessonSections.map((section, index) => section.title ? (
                        <a key={section.id} href={`#mat-lesson-section-${index + 1}`}><span aria-hidden="true">{index + 1}.</span> {section.title}</a>
                      ) : null)}
                    </nav>
                  </details>
                )}
                {matCourseModules.some(module => module.id === selectedAcademicLesson.module_id && module.course_id === "da19dad0-0496-4ab5-8bf5-bb23397940d7") && (
                  <>
                  <AcademicCourseStudyVisual lessonTitle={selectedAcademicLesson.title}/>
                  <AcademicLessonVisual key={selectedAcademicLesson.id} lessonTitle={selectedAcademicLesson.title}/>
                  </>
                )}
                <div className="portal-lesson-reader-body">
                  {selectedAcademicLessonSections.length ? (
                    selectedAcademicLessonSections.map(
                      (section, index) => (
                        <section
                          key={section.id}
                          id={`mat-lesson-section-${index + 1}`}
                          className="portal-lesson-content-section"
                          data-mat-kind={resolveProbabilitySectionKind(selectedAcademicLesson.title, section.title, academicSectionKind(section.title), matCourseModules.some(module => module.id === selectedAcademicLesson.module_id && module.course_id === "da19dad0-0496-4ab5-8bf5-bb23397940d7"))}
                        >
                          {matCourseModules.some(module => module.id === selectedAcademicLesson.module_id && module.course_id === "da19dad0-0496-4ab5-8bf5-bb23397940d7") && probabilitySectionLabel(selectedAcademicLesson.title, section.title) && (
                            <span className="mat-reader-section-label">{probabilitySectionLabel(selectedAcademicLesson.title, section.title)}</span>
                          )}
                          {section.title && (
                            <h2>
                              {section.title}
                            </h2>
                          )}

                          {section.body && (
                            <AcademicMarkdown
                              content={matCourseModules.some(module => module.id === selectedAcademicLesson.module_id && module.course_id === "da19dad0-0496-4ab5-8bf5-bb23397940d7") ? formatProbabilitySection(section.body) : section.body}
                            />
                          )}

                          {selectedAcademicLessonExercises
                            .filter(
                              (exercise) =>
                                exercise.section_id ===
                                section.id,
                            )
                            .map(
                              (exercise) => (
                                <AcademicCodeConsole
                                  key={exercise.id}
                                  title={
                                    exercise.title
                                  }
                                  instructions={
                                    exercise.instructions ||
                                    undefined
                                  }
                                  defaultLanguage={
                                    exercise.default_language
                                  }
                                  allowPython={
                                    exercise.allow_python
                                  }
                                  allowR={
                                    exercise.allow_r
                                  }
                                  pythonStarterCode={
                                    exercise.python_starter_code ||
                                    undefined
                                  }
                                  rStarterCode={
                                    exercise.r_starter_code ||
                                    undefined
                                  }
                                />
                              ),
                            )}
                        </section>
                      ),
                    )
                  ) : (
                    <div className="portal-simple-empty">
                      <strong>
                        Lesson content is being prepared
                      </strong>

                      <p>
                        This lesson does not yet have published content.
                      </p>
                    </div>
                  )}

                  {selectedAcademicLessonExercises
                    .filter(
                      (exercise) =>
                        !exercise.section_id,
                    )
                    .map(
                      (exercise) => (
                        <AcademicCodeConsole
                          key={exercise.id}
                          title={
                            exercise.title
                          }
                          instructions={
                            exercise.instructions ||
                            undefined
                          }
                          defaultLanguage={
                            exercise.default_language
                          }
                          allowPython={
                            exercise.allow_python
                          }
                          allowR={
                            exercise.allow_r
                          }
                          pythonStarterCode={
                            exercise.python_starter_code ||
                            undefined
                          }
                          rStarterCode={
                            exercise.r_starter_code ||
                            undefined
                          }
                        />
                      ),
                    )}
                </div>

                <nav
                  className="portal-lesson-navigation"
                  aria-label="Lesson navigation"
                >
                  <div>
                    {previousAcademicLesson ? (
                      <a
                        href={`${portalHref(
                          "courses",
                        )}&lesson=${encodeURIComponent(
                          previousAcademicLesson.id,
                        )}`}
                      >
                        ← Previous
                      </a>
                    ) : (
                      <span />
                    )}
                  </div>

                  <div className="portal-lesson-completion">
                    {selectedLessonCompleted ? (
                      <span className="is-complete">
                        ✓ Completed
                      </span>
                    ) : selectedEnrollmentPaused ? (
                      <span>Course paused</span>
                    ) : (
                      <MatLessonCompleteButton
  key={selectedAcademicLesson.id}
  endpoint={`/api/portal/${encodeURIComponent(
                          token,
                        )}/courses/lessons/${encodeURIComponent(
                          selectedAcademicLesson.id,
                        )}/complete`}
/>
                    )}
                  </div>

                  <div>
                    {nextAcademicLesson ? (
                      <a
                        href={`${portalHref(
                          "courses",
                        )}&lesson=${encodeURIComponent(
                          nextAcademicLesson.id,
                        )}`}
                      >
                        Next →
                      </a>
                    ) : (
                      <a href={learningHref(`/portal/${encodeURIComponent(token)}?view=courses`, matCourseModules.find(m=>m.id===selectedAcademicLesson.module_id)?.course_id || selectedAcademicCourse?.id, selectedAcademicLesson.module_id)}>Back to module →</a>
                    )}
                  </div>
                </nav>
              </div>
              </div>
            )
)}
   <MatRegressionLab courseId={matCourseModules.find(m=>m.id===selectedAcademicLesson.module_id)?.course_id || selectedAcademicCourse?.id} lessonId={selectedAcademicLesson.id}/>
 </MatLearningLesson>
)
 : (
 <MatLearningHierarchy homeHref={`/portal/${encodeURIComponent(token)}?view=courses`} selectedId={query.academicCourse} selectedModuleId={query.academicModule} assessmentHref={`/portal/${encodeURIComponent(token)}/inference-assessments`} courses={matCourseEnrollments.flatMap(enrollment => {
 const course=matAcademicCourses.find(item=>item.id===enrollment.course_id);
 if(!course||String(enrollment.status)==="withdrawn")return [];
 const lessons=orderedLessonsForCourse(course.id);
 return [{id:course.id,title:course.title,code:course.code||"Academic course",level:course.academic_level||"University",status:String(enrollment.status||"assigned"),resumeId:enrollment.current_lesson_id,modules:matCourseModules.filter(m=>m.course_id===course.id).sort((a,b)=>a.sort_order-b.sort_order||a.id.localeCompare(b.id)).map(m=>({id:m.id,title:m.title,code:m.module_key||"Module",lessons:lessons.filter(l=>l.module_id===m.id).map((l,i)=>({id:l.id,title:l.title,number:l.lesson_number||i+1,completed:completedMatLessonIds.has(l.id),href:`/portal/${encodeURIComponent(token)}?view=courses&lesson=${encodeURIComponent(l.id)}`}))}))}];
 })}/>
)}
          </section>
        )}


        {portalView === "progress" && (
          <section className="mat-a056-progress" aria-labelledby="academic-progress-heading">
            <div className="portal-simple-section-head"><div><h2 id="academic-progress-heading">Course completion</h2><p>Published lessons completed across your assigned academic courses. This is separate from tutor assessments.</p></div><a href={portalHref("courses")}>My learning →</a></div>
            {overviewLearningUnavailable ? <p role="status">Course progress is temporarily unavailable. Refresh to load your saved records.</p> : !matAcademicCourses.length ? <p>No published academic courses assigned yet.</p> : (
              <div className="mat-a056-course-grid">
                {matAcademicCourses.map(course => {
                  const lessons = orderedLessonsForCourse(course.id);
                  const summary = progressSummary(lessons.map(lesson => lesson.id), completedMatLessonIds);
                  const enrollment = matCourseEnrollments.find(item => item.course_id === course.id);
                  const next = resumeForCourse(course.id);
                  return <article key={course.id} className="mat-a056-course-card">
                    <h3>{course.title}</h3>
                    <p>{enrollment?.status === "paused" ? "Paused · read-only learning" : enrollment?.status === "completed" ? "Recorded enrolment status: completed" : "Assigned learning"}</p>
                    {summary.percent === null ? <p>No published lessons yet.</p> : <><div className="mat-lms-progress-caption"><span>{summary.done} of {summary.total} lessons completed</span><strong>{summary.percent}%</strong></div><progress className="mat-lms-progress" value={summary.done} max={summary.total} aria-label={`${course.title} completion`} /><p>{summary.remaining} remaining</p></>}
                    <div className="mat-course-card-actions">{next && <a href={lessonHref(next.id)} className="mat-course-primary">Continue learning</a>}<a href={courseOutlineHref(course.id)}>View curriculum →</a></div>
                  </article>;
                })}
              </div>
            )}
          </section>
        )}

        {/* ==================================================================
            PRIMARY ACTIONS
           ================================================================== */}
{/* ==================================================================
            NO ENGAGEMENT YET
           ================================================================== */}

        {!engagement ? (

          <div className="portal-main-grid">

            <div className="portal-primary-column">

              <section className="portal-panel portal-empty-state">

                <h2>
                  Your teaching plan is
                  being set up
                </h2>

                <p>
                  Your student record is
                  active. Once your
                  teaching engagement is
                  confirmed, sessions,
                  learning-plan topics,
                  homework and resources
                  will appear
                  automatically.
                </p>

              </section>

            </div>


            <aside
              className="portal-side-column"
              id="support"
            >

              <section className="portal-panel portal-help-card">

                <span className="portal-kicker">
                  Need something?
                </span>

                <h2>
                  Ask your tutoring team
                </h2>

                <StudentSupportForm
                  token={token}
                />

              </section>

            </aside>

          </div>

        ) : (

          <>

            {/* ==============================================================
                SUMMARY
               ============================================================== */}
{/* ==============================================================
                PROGRESS REPORT
               ============================================================== */}

            <section
              className="portal-panel portal-progress-report-panel lms-section lms-progress"
              id="progress"
            >

              <div className="portal-panel-head">

                <div>
                  <span className="portal-kicker">
                    Progress
                  </span>

                  <h2>
                    Tutoring progress
                  </h2>
                </div>


                {latestProgressReport && (
                  <span>
                    {
                      latestProgressReport.period_start
                    }{" "}
                    →{" "}
                    {
                      latestProgressReport.period_end
                    }
                  </span>
                )}

              </div>


              <div className="portal-progress-journey">

                <div className="portal-progress-journey-intro">

                  <div>
                    <span className="portal-kicker">
                      Learning journey
                    </span>

                    <h3>
                      Where you are now
                    </h3>

                    <p>
                      Your tutor assesses topics, confidence and next steps. The weighted topic score is an estimate, not course completion or a grade.
                    </p>
                  </div>


                  <div className="portal-progress-journey-score">
                    <strong>
                      {plan.length
                        ? `${averageProgress}%`
                        : "—"}
                    </strong>

                    <span>
                      Estimated topic score
                    </span>
                  </div>

                </div>


                <div className="portal-progress-journey-metrics">

                  <article>
                    <span>
                      Topics mastered
                    </span>

                    <strong>
                      {mastered}
                      {plan.length
                        ? ` / ${plan.length}`
                        : ""}
                    </strong>

                    <small>
                      Learning-plan topics
                    </small>
                  </article>


                  <article>
                    <span>
                      Current confidence
                    </span>

                    <strong>
                      {engagement.confidence != null
                        ? `${engagement.confidence}/5`
                        : "—"}
                    </strong>

                    <small>
                      Current learning record
                    </small>
                  </article>


                  <article>
                    <span>
                      Recent understanding
                    </span>

                    <strong>
                      {latestProgressReport?.average_understanding != null
                        ? `${Number(
                            latestProgressReport.average_understanding
                          ).toFixed(1)}/5`
                        : "—"}
                    </strong>

                    <small>
                      Latest report average
                    </small>
                  </article>

                </div>


                <div className="portal-progress-focus-grid">

                  <article>
                    <span>
                      Current focus
                    </span>

                    <strong>
                      {engagement.current_focus ||
                        nextPlanItem?.topic ||
                        engagement.subject}
                    </strong>

                    <p>
                      The main teaching priority in your current
                      learning record.
                    </p>
                  </article>


                  <article>
                    <span>
                      Next step
                    </span>

                    <strong>
                      {nextPlanItem?.next_step ||
                        nextPlanItem?.objective ||
                        "Your tutor will add the next step as your plan develops."}
                    </strong>

                    {nextPlanItem?.topic && (
                      <small>
                        {nextPlanItem.topic}
                      </small>
                    )}
                  </article>

                </div>

              </div>


              <div className="portal-progress-development-grid">

                <section className="portal-progress-development-card">

                  <div className="portal-progress-development-head">

                    <div>
                      <span className="portal-kicker">
                        Understanding
                      </span>

                      <h3>
                        Recent tutor understanding ratings
                      </h3>
                    </div>

                    <span className="portal-progress-trend-label">
                      {understandingTrendLabel}
                    </span>

                  </div>


                  {understandingTrendSessions.length ? (

                    <div className="portal-understanding-trend">

                      {understandingTrendSessions.map(
                        (item) => {

                          const rating =
                            Number(
                              item.understanding_rating
                            );

                          return (
                            <article key={item.id}>

                              <div className="portal-understanding-bar">

                                <i
                                  style={{
                                    height:
                                      `${(rating / 5) * 100}%`,
                                  }}
                                />

                              </div>


                              <strong>
                                {rating}/5
                              </strong>

                              <span>
                                {item.topic}
                              </span>

                              <small>
                                {portalDateTime(
                                  item.completed_at ||
                                  item.scheduled_for
                                )}
                              </small>

                            </article>
                          );
                        }
                      )}

                    </div>

                  ) : (

                    <div className="portal-progress-development-empty">
                      Understanding ratings will appear here
                      after completed lessons are assessed.
                    </div>

                  )}

                </section>


                <section className="portal-progress-development-card">

                  <div className="portal-progress-development-head">

                    <div>
                      <span className="portal-kicker">
                        Milestones
                      </span>

                      <h3>
                        Learning milestones
                      </h3>
                    </div>

                    <span className="portal-progress-milestone-total">
                      {mastered} mastered
                    </span>

                  </div>


                  {masteredMilestones.length ? (

                    <div className="portal-progress-milestone-list">

                      {masteredMilestones.map(
                        (item) => {

                          const mastery =
                            topicMastery(
                              item as any
                            );

                          return (
                            <article key={item.id}>

                              <div className="portal-progress-milestone-icon">
                                ✓
                              </div>


                              <div className="portal-progress-milestone-copy">

                                <div>
                                  <strong>
                                    {item.topic}
                                  </strong>

                                  <span>
                                    {mastery}%
                                  </span>
                                </div>


                                {item.strength_note && (
                                  <p>
                                    {item.strength_note}
                                  </p>
                                )}


                                <small>
                                  {item.last_assessed_at
                                    ? `Assessed ${portalDateTime(
                                        item.last_assessed_at
                                      )}`
                                    : "Mastered topic"}
                                </small>

                              </div>

                            </article>
                          );
                        }
                      )}

                    </div>

                  ) : (

                    <div className="portal-progress-development-empty">
                      Mastered topics will build into your
                      milestone history here.
                    </div>

                  )}

                </section>

              </div>


              {latestProgressIsNew && (
                <div className="portal-new-progress-report">

                  <div>

                    <span>
                      New progress report
                    </span>

                    <strong>
                      Your latest progress report is ready.
                    </strong>

                    <small>
                      Open it to review your tutor feedback,
                      progress summary and next focus.
                    </small>

                  </div>


                  <a
                    href={`/portal/${token}/progress/${latestProgressReport?.id}`}
                  >
                    Open report →
                  </a>

                </div>
              )}


              {latestProgressReport ? (

                <>

                  <div className="portal-progress-metric-grid">

                    <article>
                      <span>
                        Overall
                      </span>

                      <strong>
                        {latestProgressReport.overall_score ==
                        null
                          ? "—"
                          : `${latestProgressReport.overall_score}%`}
                      </strong>

                      <small>
                        {riskLabel(
                          latestProgressReport
                        )}
                      </small>
                    </article>


                    <article>
                      <span>
                        Attendance
                      </span>

                      <strong>
                        {latestProgressReport.attendance_rate ==
                        null
                          ? "—"
                          : `${Math.round(
                              latestProgressReport.attendance_rate
                            )}%`}
                      </strong>

                      <small>
                        {
                          latestProgressReport.sessions_completed
                        }{" "}
                        attended ·{" "}
                        {
                          latestProgressReport.sessions_missed
                        }{" "}
                        missed
                      </small>
                    </article>


                    <article>
                      <span>
                        Homework
                      </span>

                      <strong>
                        {latestProgressReport.homework_completion_rate ==
                        null
                          ? "—"
                          : `${Math.round(
                              latestProgressReport.homework_completion_rate
                            )}%`}
                      </strong>

                      <small>
                        {
                          latestProgressReport.homework_completed
                        }
                        /
                        {
                          latestProgressReport.homework_total
                        }{" "}
                        completed
                      </small>
                    </article>


                    <article>
                      <span>
                        Understanding
                      </span>

                      <strong>
                        {latestProgressReport.average_understanding ==
                        null
                          ? "—"
                          : `${Number(
                              latestProgressReport.average_understanding
                            ).toFixed(
                              1
                            )}/5`}
                      </strong>

                      <small>
                        Session average
                      </small>
                    </article>

                  </div>


                  <div className="portal-progress-copy">

                    {latestProgressReport.summary && (
                      <div>
                        <strong>
                          Summary
                        </strong>

                        <p>
                          {
                            latestProgressReport.summary
                          }
                        </p>
                      </div>
                    )}


                    {latestProgressReport.strengths && (
                      <div>
                        <strong>
                          Strengths
                        </strong>

                        <p>
                          {
                            latestProgressReport.strengths
                          }
                        </p>
                      </div>
                    )}


                    {latestProgressReport.areas_for_improvement && (
                      <div>
                        <strong>
                          Areas to
                          develop
                        </strong>

                        <p>
                          {
                            latestProgressReport.areas_for_improvement
                          }
                        </p>
                      </div>
                    )}


                    {latestProgressReport.next_focus && (
                      <div>
                        <strong>
                          Next focus
                        </strong>

                        <p>
                          {
                            latestProgressReport.next_focus
                          }
                        </p>
                      </div>
                    )}

                  </div>


                  <div className="portal-progress-actions">

                    <a
                      className="button button-secondary"
                      href={`/portal/${token}/progress/${latestProgressReport.id}`}
                    >
                      Open printable
                      report →
                    </a>


                    {progressReports.length >
                      1 && (
                      <span>
                        {
                          progressReports.length
                        }{" "}
                        reports available
                      </span>
                    )}

                  </div>

                </>

              ) : (

                <div className="portal-empty">
                  Your first progress
                  report will appear
                  here once your tutor
                  has enough learning
                  data to create one.
                </div>

              )}


              {progressReports.length > 1 && (
                <section className="mat-a056-report-history" aria-label="Earlier tutor reports">
                  <h3>Earlier published tutor reports</h3>
                  <p>Reports for the selected tutoring subject.</p>
                  <ul>{progressReports.slice(1).map(report => <li key={report.id}><a href={`/portal/${encodeURIComponent(token)}/progress/${encodeURIComponent(report.id)}`} >{report.period_start} – {report.period_end}</a><span>{report.overall_score == null ? "No overall score" : `${report.overall_score}% reported score`}</span></li>)}</ul>
                </section>
              )}

              {plan.length > 0 && (

                <div className="portal-topic-mastery-grid">

                  {plan.map(
                    (item) => {

                      const mastery =
                        topicMastery(
                          item as any
                        );

                      return (
                        <article
                          key={
                            item.id
                          }
                        >

                          <div>
                            <strong>
                              {
                                item.topic
                              }
                            </strong>

                            <span>
                              {
                                mastery
                              }
                              %
                            </span>
                          </div>


                          <div className="portal-progress-track">
                            <i
                              style={{
                                width:
                                  `${mastery}%`,
                              }}
                            />
                          </div>


                          <small>
                            {masteryLabel(
                              mastery
                            )}

                            {(item as any)
                              .next_step
                              ? ` · Next: ${
                                  (
                                    item as any
                                  )
                                    .next_step
                                }`
                              : ""}
                          </small>

                        </article>
                      );
                    }
                  )}

                </div>

              )}

            </section>


            {/* ==============================================================
                MAIN PORTAL GRID
               ============================================================== */}

            <div className="portal-main-grid">

              {/* ------------------------------------------------------------
                  PRIMARY COLUMN
                 ------------------------------------------------------------ */}

              <div className="portal-primary-column">

                {/* ==========================================================
                    SESSION WORKSPACE
                   ========================================================== */}

                <section
                  className="portal-session-workspace lms-section lms-calendar"
                  id="calendar"
                >
                  <div className="portal-session-workspace-head">
                    <div>
                      <span className="portal-kicker">
                        Sessions
                      </span>

                      <h2>
                        Your next lesson
                      </h2>

                      <p>
                        Prepare, join and manage your tutoring sessions
                        from one place.
                      </p>
                    </div>

                    <div className="portal-session-workspace-tools">

                      <span className="portal-session-workspace-count">
                        {upcomingSessions.length}{" "}
                        {upcomingSessions.length === 1
                          ? "session booked"
                          : "sessions booked"}
                      </span>

                      <a
                        className="portal-session-workspace-archive"
                        href={`/portal/${encodeURIComponent(
                          token
                        )}/recordings?course=${encodeURIComponent(
                          engagement.id
                        )}`}
                      >
                        Recording archive →
                      </a>

                    </div>
                  </div>


                  {portalView === "calendar" && courses.length > 0 && allSessionsOverview(false)}

                  {nextSession ? (
                    <article className="portal-session-next-card">

                      <div className="portal-session-next-main">

                        <span className="portal-session-next-label">
                          {scheduledWindow(nextSession, now) === "current" ? "Scheduled session window" : "Next lesson"}
                        </span>

                        <h3>
                          {nextSession.topic}
                        </h3>

                        <strong>
                          {studentFormatDateTime(
                            nextSession.scheduled_for
                          )}
                        </strong>

                        <div className="portal-session-next-meta">

                          <span>
                            {nextSession.duration_minutes} minutes
                          </span>

                          <span>
                            {tutor?.name
                              ? `Tutor: ${tutor.name}`
                              : "Your MAT tutor"}
                          </span>

                        </div>

                      </div>


                      <div className="portal-session-next-actions">

                        {nextMeetingUrl && (
                          <a
                            className="button button-primary"
                            href={nextMeetingUrl}
                            target="_blank"
                            rel="noopener noreferrer"
                          >
                            Join lesson
                          </a>
                        )}

                        <a
                          className="button button-secondary"
                          href="#session-change"
                        >
                          Manage booking
                        </a>

                      </div>

                    </article>
                  ) : (
                    <div className="portal-session-no-booking">

                      <div>
                        <span className="portal-kicker">
                          Next lesson
                        </span>

                        <h3>
                          No lesson is currently booked
                        </h3>

                        <p>
                          When you are ready to continue, send your
                          preferred date, time and lesson topic to your
                          tutoring team.
                        </p>
                      </div>

                      <a
                        className="button button-primary"
                        href="#session-request"
                      >
                        Request next lesson
                      </a>

                    </div>
                  )}


                  <div className="portal-session-preparation-grid">

                    <article>
                      <span>
                        Current learning focus
                      </span>

                      <strong>
                        {engagement.current_focus ||
                          completedSessions[0]?.next_topic ||
                          nextSession?.topic ||
                          engagement.subject}
                      </strong>

                      <p>
                        This is the teaching priority currently connected
                        to your learning record.
                      </p>

                      {engagement.confidence != null && (
                        <small>
                          Current confidence:{" "}
                          {engagement.confidence}/5
                        </small>
                      )}
                    </article>


                    <article>
                      <span>
                        Before your lesson
                      </span>

                      <strong>
                        Prepare for the next session
                      </strong>

                      <p>
                        {completedSessions[0]?.homework_summary ||
                          "Review your recent lesson notes, complete any open practice and bring questions you want to discuss."}
                      </p>

                      <a
                        href={`/portal/${encodeURIComponent(
                          token
                        )}?view=assignments&course=${encodeURIComponent(
                          engagement.id
                        )}`}
                      >
                        Check assignments →
                      </a>
                    </article>


                    <article>
                      <span>
                        Recent learning
                      </span>

                      <strong>
                        {completedSessions[0]
                          ? completedSessions[0].topic
                          : "Your lesson history will build here"}
                      </strong>

                      <p>
                        {completedSessions[0]?.lesson_notes ||
                          "After each completed lesson, tutor notes, understanding, practice and next steps stay attached to your record."}
                      </p>

                      <a href={`/portal/${encodeURIComponent(token)}?view=lessons&course=${encodeURIComponent(engagement.id)}#lesson-history`}>
                        Review lesson history →
                      </a>
                    </article>

                  </div>


                  {upcomingSessions.length > 1 && (
                    <section className="portal-session-later">

                      <div className="portal-session-later-head">
                        <div>
                          <span className="portal-kicker">
                            Coming up
                          </span>

                          <h3>
                            Later sessions
                          </h3>
                        </div>

                        <span>
                          {upcomingSessions.length - 1} more booked
                        </span>
                      </div>


                      <div className="portal-session-later-list">

                        {upcomingSessions
                          .slice(1)
                          .map((item) => {
                            const meetingUrl =
                              safeExternalUrl(
                                item.meeting_url
                              );

                            return (
                              <article key={item.id}>

                                <div className="portal-session-later-date">
                                  <strong>
                                    {studentFormatDateTime(
                                      item.scheduled_for
                                    )}
                                  </strong>

                                  <small>
                                    {item.duration_minutes} min
                                  </small>
                                </div>

                                <div className="portal-session-later-topic">
                                  <strong>
                                    {item.topic}
                                  </strong>

                                  <small>
                                    {tutor?.name
                                      ? `Tutor: ${tutor.name}`
                                      : "MAT tutoring session"}
                                  </small>
                                </div>

                                {meetingUrl && (
                                  <a
                                    href={meetingUrl}
                                    target="_blank"
                                    rel="noopener noreferrer"
                                  >
                                    Join ↗
                                  </a>
                                )}

                              </article>
                            );
                          })}

                      </div>

                    </section>
                  )}


                  {upcomingSessions.length > 0 && (
                    <div
                      className="portal-session-manage"
                      id="session-change"
                    >
                      <div className="portal-session-manage-copy">
                        <span className="portal-kicker">
                          Manage booking
                        </span>

                        <strong>
                          Need to change a session?
                        </strong>

                        <p>
                          Request another time or ask to cancel.
                          Your existing booking stays confirmed until
                          your tutoring team approves the change.
                        </p>
                      </div>

                      <div className="portal-session-manage-form">
                        <SessionChangeRequestForm
                          token={token}
                          initialTimeZone={
                            savedStudentTimeZone
                          }
                          engagementId={
                            engagement.id
                          }
                          defaultSessionId={
                            nextSession?.id
                          }
                          sessions={upcomingSessions.map(
                            (item) => ({
                              id: item.id,
                              scheduledFor:
                                item.scheduled_for as string,
                              topic:
                                item.topic,
                              durationMinutes:
                                item.duration_minutes,
                            })
                          )}
                        />
                      </div>
                    </div>
                  )}

                </section>


                {/* ==========================================================
                    LEARNING PLAN
                   ========================================================== */}

                <section className="portal-panel portal-learning-plan-panel lms-section lms-progress">

                  <div className="portal-panel-head">

                    <div>
                      <span className="portal-kicker">
                        Roadmap
                      </span>

                      <h2>
                        Your learning plan
                      </h2>

                      <p className="portal-learning-roadmap-intro">
                        Topics move through four stages as your tutor
                        reviews your understanding, evidence and next
                        learning steps.
                      </p>
                    </div>


                    <span>
                      {mastered} of {plan.length} mastered
                    </span>

                  </div>


                  {plan.length ? (

                    <div className="portal-learning-roadmap-grid">

                      {learningPlanStages.map(
                        (stage) => (

                          <section
                            key={stage.status}
                            className={`portal-learning-stage stage-${stage.status}`}
                          >

                            <div className="portal-learning-stage-head">

                              <div>

                                <span
                                  className="portal-learning-stage-dot"
                                  aria-hidden="true"
                                />

                                <strong>
                                  {stage.title}
                                </strong>

                              </div>


                              <span className="portal-learning-stage-count">
                                {stage.items.length}
                              </span>

                            </div>


                            <p className="portal-learning-stage-description">
                              {stage.description}
                            </p>


                            <div className="portal-learning-stage-topics">

                              {stage.items.map(
                                (item) => {

                                  const mastery =
                                    topicMastery(
                                      item as any
                                    );

                                  return (

                                    <article
                                      key={item.id}
                                      className="portal-learning-roadmap-topic"
                                    >

                                      <div className="portal-learning-roadmap-topic-head">

                                        <strong>
                                          {item.topic}
                                        </strong>

                                        <span>
                                          {mastery}%
                                        </span>

                                      </div>


                                      <div
                                        className="progress-mini-bar"
                                        aria-label={`${item.topic} mastery ${mastery}%`}
                                      >
                                        <i
                                          style={{
                                            width: `${mastery}%`,
                                          }}
                                        />
                                      </div>


                                      {item.objective && (
                                        <p className="portal-learning-roadmap-objective">
                                          {item.objective}
                                        </p>
                                      )}


                                      <div className="portal-learning-roadmap-meta">

                                        <span>
                                          {item.priority} priority
                                        </span>

                                        <span>
                                          {
                                            progressStatusLabels[
                                              item.progress_status
                                            ]
                                          }
                                        </span>

                                      </div>


                                      {item.strength_note && (

                                        <div className="portal-learning-roadmap-note">

                                          <span>
                                            Evidence
                                          </span>

                                          <p>
                                            {item.strength_note}
                                          </p>

                                        </div>

                                      )}


                                      {item.next_step && (

                                        <div className="portal-learning-roadmap-note is-next">

                                          <span>
                                            Next step
                                          </span>

                                          <p>
                                            {item.next_step}
                                          </p>

                                        </div>

                                      )}

                                    </article>

                                  );
                                }
                              )}


                              {!stage.items.length && (

                                <div className="portal-learning-stage-empty">
                                  No topics in this stage yet.
                                </div>

                              )}

                            </div>

                          </section>

                        )
                      )}

                    </div>

                  ) : (

                    <div className="portal-empty">
                      Your tutoring team has not added
                      learning-plan topics yet.
                    </div>

                  )}

                </section>


                {/* ==========================================================
                    HOMEWORK
                   ========================================================== */}

                <section
                  className="portal-panel lms-section lms-assignments"
                  id="homework"
                >

                  <div className="portal-panel-head">

                    <div>
                      <span className="portal-kicker">
                        Practice
                      </span>

                      <h2>
                        Assignments
                      </h2>
                    </div>

                    <span>
                      {
                        homework.length
                      }{" "}
                      items
                    </span>

                  </div>


                  <div className="mat-assignment-summary" aria-label="Assignment status summary">
                    <span><strong>{assignmentCounts.assigned}</strong> Awaiting work</span>
                    <span><strong>{assignmentCounts.submitted}</strong> Submitted</span>
                    <span><strong>{assignmentCounts.reviewed}</strong> Reviewed</span>
                    <span><strong>{assignmentCounts.closed}</strong> Closed</span>
                  </div>
                  {learningMaterialsUnavailable && <p role="alert" className="portal-empty">Assignment files could not be loaded. Refresh before uploading another copy.</p>}
                  <div className="portal-homework-list">

                    {orderedHomework.map(
                      (item) => {

                        const submission =
                          submissionByHomework[
                            item.id
                          ] ||
                          null;

                        const deadline = assignmentDeadline(item.status, item.due_date, todayKey);
                        return (
                          <article key={item.id} id={`assignment-${item.id}`}>

                            <div className="portal-homework-copy">

                              <div>

                                <strong>
                                  {
                                    item.title
                                  }
                                </strong>


                                <span
                                  className={`portal-status homework-${item.status}`}
                                >
                                  {
                                    homeworkStatusLabels[
                                      item
                                        .status
                                    ]
                                  }
                                </span>

                              </div>


                              <small>
                                {item.due_date
                                  ? `Due ${formatDate(
                                      item.due_date
                                    )}`
                                  : "No due date"}
                                {deadline && <strong className="mat-assignment-deadline"> · {deadline}</strong>}
                              </small>


                              {item.description && (
                                <p>
                                  {
                                    item.description
                                  }
                                </p>
                              )}


                              {item.tutor_feedback && (

                                <div className="portal-feedback">

                                  <span>
                                    Tutor
                                    feedback
                                  </span>

                                  <p>
                                    {
                                      item.tutor_feedback
                                    }
                                  </p>

                                </div>

                              )}


                              {submission && (
                                <small>
                                  Last
                                  submitted{" "}
                                  {portalDateTime(
                                    submission.submitted_at
                                  )}
                                </small>
                              )}

                            </div>


                            {(!learningMaterialsUnavailable || !canSubmitAssignment(item.status)) && (

                              <HomeworkAssignmentSubmission
                                token={token}
                                engagementId={engagement.id}
                                homeworkId={item.id}
                                homeworkTitle={item.title}
                                readOnly={!canSubmitAssignment(item.status)}
                                filesUnavailable={learningMaterialsUnavailable}
                                existing={
                                  submission
                                    ? {
                                        note: submission.note,
                                        submission_url:
                                          submission.submission_url,
                                      }
                                    : null
                                }
                                materials={
                                  assignmentMaterialByHomework.get(item.id) || []
                                }
                                timeZone={studentTimeZone}
                              />

                            )}

                          </article>
                        );
                      }
                    )}


                    {!homework.length && (
                      <div className="portal-empty">
                        No homework has
                        been assigned
                        yet.
                      </div>
                    )}

                  </div>

                </section>


                {/* ==========================================================
                    HELP WORKSPACE
                   ========================================================== */}

                <section
                  className="portal-panel portal-help-workspace lms-section lms-help"
                  id="help-workspace"
                >

                  <div className="portal-help-workspace-head">

                    <div>
                      <span className="portal-kicker">
                        Student support
                      </span>

                      <h2>
                        How can we help?
                      </h2>

                      <p>
                        Choose the area that best matches what you need.
                        Your tutoring team can help between lessons as well
                        as during your scheduled sessions.
                      </p>
                    </div>


                    <div className="portal-help-open-count">

                      <strong>
                        {activeSupportRequests}
                      </strong>

                      <span>
                        open{" "}
                        {activeSupportRequests === 1
                          ? "request"
                          : "requests"}
                      </span>

                    </div>

                  </div>


                  <div className="portal-help-route-grid">

                    <a
                      href={portalHref("calendar")}
                      className="portal-help-route-card is-session"
                    >
                      <span>
                        Sessions
                      </span>

                      <strong>
                        Book, reschedule or cancel
                      </strong>

                      <p>
                        Request a new lesson or make a change to an
                        existing booking.
                      </p>

                      <b>
                        Open Sessions →
                      </b>
                    </a>


                    <a
                      href="#ask-support"
                      className="portal-help-route-card"
                    >
                      <span>
                        Lesson / topic
                      </span>

                      <strong>
                        Ask a learning question
                      </strong>

                      <p>
                        Tell your tutor what topic, method or explanation
                        you need help with.
                      </p>

                      <b>
                        Ask below ↓
                      </b>
                    </a>


                    <a
                      href={portalHref("assignments")}
                      className="portal-help-route-card"
                    >
                      <span>
                        Homework
                      </span>

                      <strong>
                        Assignment support
                      </strong>

                      <p>
                        Review your assignment first, upload your work,
                        or ask your tutor a question.
                      </p>

                      <b>
                        Open Assignments →
                      </b>
                    </a>


                    <a
                      href={portalHref("resources")}
                      className="portal-help-route-card"
                    >
                      <span>
                        Resources
                      </span>

                      <strong>
                        Find learning material
                      </strong>

                      <p>
                        Check worksheets, lesson files and other resources
                        already shared with you.
                      </p>

                      <b>
                        Open Resources →
                      </b>
                    </a>


                    <a
                      href="#ask-support"
                      className="portal-help-route-card"
                    >
                      <span>
                        Technical
                      </span>

                      <strong>
                        Report a portal problem
                      </strong>

                      <p>
                        Tell us if something is not loading, opening or
                        working correctly.
                      </p>

                      <b>
                        Report below ↓
                      </b>
                    </a>


                    <a
                      href="#ask-support"
                      className="portal-help-route-card"
                    >
                      <span>
                        General
                      </span>

                      <strong>
                        Something else?
                      </strong>

                      <p>
                        Send your tutoring team a message if your question
                        does not fit another category.
                      </p>

                      <b>
                        Send a message ↓
                      </b>
                    </a>

                  </div>


                  <div className="portal-help-workspace-grid">

                    <section
                      className="portal-help-contact-card"
                      id="ask-support"
                    >

                      <div className="portal-help-card-head">

                        <div>
                          <span className="portal-kicker">
                            Contact your team
                          </span>

                          <h3>
                            Send a support request
                          </h3>

                          <p>
                            Choose the most relevant category and explain
                            what you need. Your request stays attached to
                            your student record.
                          </p>
                        </div>

                      </div>


                      <StudentSupportForm
                        token={token}
                      />

                    </section>


                    <section className="portal-help-history-card">

                      <div className="portal-help-card-head">

                        <div>
                          <span className="portal-kicker">
                            Request history
                          </span>

                          <h3>
                            Recent requests
                          </h3>

                          <p>
                            Track whether your request has been received,
                            is being worked on, or has been resolved.
                          </p>
                        </div>

                      </div>


                      <div className="portal-help-request-list">

                        {courseSupportRequests
                          .slice(0, 8)
                          .map(
                            (item: any) => (

                              <article
                                key={item.id}
                                className="portal-help-request"
                              >

                                <div className="portal-help-request-top">

                                  <div>

                                    <span>
                                      {supportCategoryLabel(
                                        item.category
                                      )}
                                    </span>

                                    <small>
                                      {portalDateTime(
                                        item.created_at
                                      )}
                                    </small>

                                  </div>


                                  <strong
                                    className={`portal-help-request-status status-${item.status}`}
                                  >
                                    {supportStatusLabel(
                                      item.status
                                    )}
                                  </strong>

                                </div>


                                <p>
                                  {item.category ===
                                  "session_request"
                                    ? "Scheduling request submitted through your Sessions workspace."
                                    : item.message}
                                </p>


                                {item.admin_note && (

                                  <div className="portal-help-team-update">

                                    <span>
                                      Tutoring team update
                                    </span>

                                    <p>
                                      {item.admin_note}
                                    </p>

                                  </div>

                                )}

                              </article>

                            )
                          )}


                        {!courseSupportRequests.length && (

                          <div className="portal-help-history-empty">

                            <strong>
                              No support requests yet
                            </strong>

                            <p>
                              When you contact your tutoring team,
                              your recent requests and their status
                              will appear here.
                            </p>

                          </div>

                        )}

                      </div>

                    </section>

                  </div>

                </section>


                {/* ==========================================================
                    SESSION HISTORY
                   ========================================================== */}

                <section
                  className="portal-panel portal-lesson-history-panel lms-section lms-lessons"
                  id="lesson-history"
                >
                  <div className="mat-history-heading">
                    <div>
                      <h2>Lesson history</h2>
                      <p>{completedSessions.length} completed {completedSessions.length === 1 ? "session" : "sessions"}</p>
                    </div>
                    <a href={`/portal/${encodeURIComponent(token)}?view=calendar&course=${encodeURIComponent(engagement.id)}`}>
                      Upcoming sessions →
                    </a>
                  </div>

                  <div className="mat-history-list">
                    {completedSessions.map((item) => {
                      const recordings = recordingBySession.get(item.id) || [];
                      return (
                        <details className="mat-history-record" key={item.id}>
                          <summary>
                            <div className="mat-history-record-heading">
                              <strong>{item.topic}</strong>
                              <span>{studentFormatDateTime(item.completed_at || item.scheduled_for)} · {item.duration_minutes} min</span>
                            </div>
                            <div className="mat-history-record-meta">
                              {recordings.length > 0 && <span>{recordings.length} {recordings.length === 1 ? "recording file" : "recording files"}</span>}
                              <span className="mat-history-expand" aria-hidden="true" />
                            </div>
                          </summary>
                          <div className="mat-history-record-content">
                            <StudentLessonContinuityRecord
                              token={token}
                              sessionId={item.id}
                              courseId={engagement.id}
                              lessonNotes={item.lesson_notes}
                              understandingRating={item.understanding_rating}
                              homeworkSummary={item.homework_summary}
                              nextTopic={item.next_topic}
                              recordings={recordings}
                              linkedHomework={(homework as any[])
                                .filter((homeworkItem) => homeworkItem.source_session_id === item.id)
                                .map((homeworkItem) => ({
                                  id: homeworkItem.id,
                                  title: homeworkItem.title,
                                  description: homeworkItem.description || null,
                                  due_date: homeworkItem.due_date || null,
                                  status: homeworkItem.status,
                                }))}
                            />
                          </div>
                        </details>
                      );
                    })}
                    {!completedSessions.length && (
                      <div className="portal-empty">No completed sessions yet.</div>
                    )}
                  </div>
                  <div className="mat-history-archive-link">
                    {portalView === "lessons" && query.plans === "1" ? (
                      <a href={`/portal/${encodeURIComponent(token)}?view=lessons&course=${encodeURIComponent(engagement.id)}#lesson-history`}>Hide teaching plans</a>
                    ) : (
                      <a href={`/portal/${encodeURIComponent(token)}?view=lessons&course=${encodeURIComponent(engagement.id)}&plans=1#this-week`}>View published teaching plans →</a>
                    )}
                  </div>
                </section>

                {portalView === "lessons" && query.plans === "1" && (
                  <div className="lms-section lms-lessons" id="this-week">
                    <StudentWeeklyJourney token={token} engagementId={engagement.id} timeZone={studentTimeZone} />
                  </div>
                )}


              </div>


              {/* ------------------------------------------------------------
                  SIDEBAR
                 ------------------------------------------------------------ */}

              <aside className="portal-side-column">

                {/* ==========================================================
                    TUTOR
                   ========================================================== */}


                {/* ==========================================================
                    CURRENT ENGAGEMENT
                   ========================================================== */}


                {/* ==========================================================
                    SESSION REQUEST
                   ========================================================== */}

                <section
                  className="portal-panel portal-help-card lms-section lms-calendar"
                  id="session-request"
                >
                  <span className="portal-kicker">
                    Continue tutoring
                  </span>

                  <h2>
                    Request your next
                    session
                  </h2>

                  <p>
                    Tell us when you
                    would prefer to meet
                    and what you want to
                    work on. Your
                    tutoring team will
                    review the request
                    before confirming
                    the session.
                  </p>

                  <SessionRequestForm
                    token={token}
                    initialTimeZone={
                      savedStudentTimeZone
                    }
                    engagementId={
                      engagement.id
                    }
                  defaultDurationMinutes={
                      engagement.session_duration_minutes
                    }
                  />
                </section>


                {/* ==========================================================
                    RESOURCES
                   ========================================================== */}

                <section
                  className="portal-panel portal-learning-materials-panel lms-section lms-resources"
                  id="materials"
                >

                  <div className="portal-panel-head portal-materials-heading">

                    <div>
                      <span className="portal-kicker">
                        File library
                      </span>

                      <h2>
                        Materials & files
                      </h2>

                      <p>
                        Keep worksheets,
                        tutor notes,
                        datasets, slides
                        and your own work
                        together with your
                        tutoring record.
                      </p>
                    </div>


                    <div className="portal-material-counts">

                      <div>
                        <span>
                          From tutor
                        </span>

                        <strong>
                          {
                            learningMaterialsUnavailable ? "—" : tutorSharedMaterials.length
                          }
                        </strong>
                      </div>

                      <div>
                        <span>
                          Your uploads
                        </span>

                        <strong>
                          {
                            learningMaterialsUnavailable ? "—" : studentSharedMaterials.length
                          }
                        </strong>
                      </div>

                    </div>

                  </div>


                  <div className="portal-material-workspace-grid">

                    <div className="portal-material-library">

                      <div className="portal-material-library-head">

                        <div>
                          <strong>
                            Shared files
                          </strong>

                          <span>
                            Tutor materials
                            and your uploads
                          </span>
                        </div>

                        <span>
                          {
                            learningMaterialsUnavailable ? "—" : generalLearningMaterials.length
                          }{" "}
                          total
                        </span>

                      </div>


                      {learningMaterialsUnavailable ? <p role="alert" className="portal-empty">Shared files could not be loaded. Refresh to try again.</p> : <LearningMaterialsList
                        searchable
                        materials={
                          generalLearningMaterials
                        }
                        viewerRole="student"
                        timeZone={studentTimeZone}
                        downloadBaseUrl={`/api/portal/${encodeURIComponent(
                          token
                        )}/materials`}
                        emptyText="Your tutor can share worksheets, notes, slides, datasets and other learning material here."
                      />}

                    </div>


                    <aside className="portal-material-upload">

                      <LearningMaterialUploadForm
                        role="student"
                        endpoint={`/api/portal/${encodeURIComponent(
                          token
                        )}/materials`}
                        engagementId={
                          engagement.id
                        }
                        defaultCategory="submission"
                      />

                    </aside>

                  </div>

                </section>

                <section className="portal-panel portal-recordings-library-card lms-section lms-resources">
                  <div className="portal-panel-head compact">
                    <div>
                      <span className="portal-kicker">
                        Lesson media archive
                      </span>

                      <h2>
                        Recording archive
                      </h2>
                    </div>
                  </div>

                  <p>
                    Recordings stay attached to completed lesson records in Sessions.
                    Use the archive when you want to browse every recording and transcript for this course.
                  </p>

                  <a
                    className="button button-secondary"
                    href={`/portal/${encodeURIComponent(token)}/recordings?course=${encodeURIComponent(
                      engagement.id
                    )}`}
                  >
                    Browse recording archive →
                  </a>
                </section>

                {resources.length > 0 && (


                <section
                  className="portal-panel lms-section lms-resources"
                  id="resources"
                >

                  <div className="portal-panel-head compact">

                    <div>
                      <span className="portal-kicker">
                        Materials
                      </span>

                      <h2>
                        Links & references
                      </h2>
                    </div>

                  </div>


                  <div className="portal-resource-list">

                    {resources.map(
                      (item) => {

                        const href =
                          safeExternalUrl(
                            item.url
                          );

                        return (
                          <article
                            key={
                              item.id
                            }
                          >

                            <div>

                              <span>
                                {
                                  item.resource_type
                                }
                              </span>

                              <strong>
                                {
                                  item.title
                                }
                              </strong>


                              {item.note && (
                                <p>
                                  {
                                    item.note
                                  }
                                </p>
                              )}

                            </div>


                            {href && (
                              <a
                                href={
                                  href
                                }
                                target="_blank"
                                rel="noopener noreferrer"
                              >
                                Open ↗
                              </a>
                            )}

                          </article>
                        );
                      }
                    )}


                    {!resources.length && (
                      <div className="portal-empty">
                        Useful links and references shared by your tutoring team will appear here.
                      </div>
                    )}

                  </div>

                </section>
                )}


                {/* ==========================================================
                    SUPPORT
                   ========================================================== */}

                <section
                  className="portal-panel portal-help-card lms-section lms-help"
                  id="support"
                >

                  <span className="portal-kicker">
                    Need something?
                  </span>

                  <h2>
                    Ask your tutoring
                    team
                  </h2>

                  <p>
                    Use this for lesson
                    questions, homework,
                    a missing resource,
                    technical help or
                    anything else that
                    needs follow-up.
                  </p>


                  <StudentSupportForm
                    token={token}
                    engagementId={
                      engagement?.id ||
                      null
                    }
                  />


                  <div className="portal-upgrade-support-history">

                    <h3>
                      Your recent
                      requests
                    </h3>


                    {supportRequests
                      .slice(
                        0,
                        5
                      )
                      .map(
                        (item) => (

                          <article
                            key={
                              item.id
                            }
                          >

                            <div>

                              <strong>
                                {supportCategoryLabel(
                                  item.category
                                )}
                              </strong>


                              <span
                                className={`portal-upgrade-support-status is-${item.status}`}
                              >
                                {supportStatusLabel(
                                  item.status
                                )}
                              </span>

                            </div>


                            <p
                              style={{
                                whiteSpace:
                                  "pre-line",
                              }}
                            >
                              {
                                item.message
                              }
                            </p>


                            <small>
                              {portalDateTime(
                                item.created_at
                              )}
                            </small>

                          </article>

                        )
                      )}


                    {!supportRequests.length && (
                      <p className="portal-upgrade-support-empty">
                        You have not
                        sent any support
                        requests yet.
                      </p>
                    )}

                  </div>

                </section>

              </aside>

            </div>

          </>

        )}

      </div>

    </div>
  );
}
