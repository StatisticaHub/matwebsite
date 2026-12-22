import "server-only";

import {
  tool,
} from "@openai/agents";

import {
  z,
} from "zod";

import {
  assertMatAiToolPermission,
} from "@/lib/ai-operations/permissions";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

const HOUR =
  60 * 60 * 1000;

function cleanText(
  value: string | null,
  max = 1600,
) {
  if (!value) {
    return null;
  }

  const text =
    value.trim();

  if (
    text.length <= max
  ) {
    return text;
  }

  return `${text.slice(
    0,
    max,
  )}\n[truncated]`;
}

function throwQueryError(
  label: string,
  error: {
    message?: string;
  } | null,
) {
  if (!error) {
    return;
  }

  throw new Error(
    `${label}: ${
      error.message ||
      "unknown database error"
    }`,
  );
}

function createSessionOperationsSnapshotTool(
  agentSlug: string,
) {
  return tool({
    name:
      "inspect_mat_session_operations",

    description:
      "Read MAT's live tutoring-session operations. Returns upcoming sessions, past sessions still marked planned, sessions needing close-out, unresolved scheduling/change requests and recent completed sessions. Read-only. Use this when current class scheduling or session state matters.",

    parameters:
      z.object({
        hoursAhead:
          z
            .number()
            .int()
            .min(1)
            .max(168),

        recentCompletedLimit:
          z
            .number()
            .int()
            .min(1)
            .max(50),
      }),

    async execute({
      hoursAhead,
      recentCompletedLimit,
    }) {
      await assertMatAiToolPermission({
        agentSlug,
        toolKey:
          "session.read",
        requiredAccess:
          "read",
      });

      const supabase =
        createAdminClient();

      const now =
        new Date();

      const nowIso =
        now.toISOString();

      const futureIso =
        new Date(
          now.getTime() +
            hoursAhead *
              HOUR,
        ).toISOString();

      const [
        upcomingResponse,
        pastPlannedResponse,
        requestsResponse,
        recentCompletedResponse,
      ] =
        await Promise.all([
          supabase
            .from(
              "tutoring_sessions",
            )
            .select(
              "id,scheduled_for,completed_at,duration_minutes,status,topic,understanding_rating,zoom_meeting_id,zoom_started_at,zoom_ended_at,meeting_url,zoom_synced_at,engagement_id,tutor_id,session_tutor:tutors(name),tutoring_engagements(student_id,subject,title,students(name),tutors(name))",
            )
            .eq(
              "status",
              "planned",
            )
            .gte(
              "scheduled_for",
              nowIso,
            )
            .lte(
              "scheduled_for",
              futureIso,
            )
            .order(
              "scheduled_for",
              {
                ascending:
                  true,
              },
            )
            .limit(100),

          supabase
            .from(
              "tutoring_sessions",
            )
            .select(
              "id,scheduled_for,completed_at,duration_minutes,status,topic,understanding_rating,zoom_meeting_id,zoom_started_at,zoom_ended_at,meeting_url,zoom_synced_at,engagement_id,tutor_id,session_tutor:tutors(name),tutoring_engagements(student_id,subject,title,students(name),tutors(name))",
            )
            .eq(
              "status",
              "planned",
            )
            .lt(
              "scheduled_for",
              nowIso,
            )
            .order(
              "scheduled_for",
              {
                ascending:
                  false,
              },
            )
            .limit(100),

          supabase
            .from(
              "student_support_requests",
            )
            .select(
              "id,created_at,student_id,engagement_id,category,message,status,admin_note",
            )
            .eq(
              "category",
              "session_request",
            )
            .in(
              "status",
              [
                "new",
                "in_progress",
              ],
            )
            .order(
              "created_at",
              {
                ascending:
                  true,
              },
            )
            .limit(100),

          supabase
            .from(
              "tutoring_sessions",
            )
            .select(
              "id,scheduled_for,completed_at,duration_minutes,status,topic,understanding_rating,engagement_id,tutor_id,session_tutor:tutors(name),tutoring_engagements(student_id,subject,title,students(name),tutors(name))",
            )
            .eq(
              "status",
              "completed",
            )
            .order(
              "completed_at",
              {
                ascending:
                  false,
              },
            )
            .limit(
              recentCompletedLimit,
            ),
        ]);

      throwQueryError(
        "Could not load upcoming MAT sessions",
        upcomingResponse.error,
      );

      throwQueryError(
        "Could not load past planned MAT sessions",
        pastPlannedResponse.error,
      );

      throwQueryError(
        "Could not load MAT session requests",
        requestsResponse.error,
      );

      throwQueryError(
        "Could not load completed MAT sessions",
        recentCompletedResponse.error,
      );

      const upcoming =
        upcomingResponse.data ||
        [];

      const pastPlanned =
        pastPlannedResponse.data ||
        [];

      const requests =
        requestsResponse.data ||
        [];

      const recentCompleted =
        recentCompletedResponse.data ||
        [];

      const needsCloseOut =
        pastPlanned.filter(
          (session) =>
            Boolean(
              session.zoom_ended_at,
            ),
        );

      const meetingReadinessIssues =
        upcoming.filter(
          (session) =>
            !session.meeting_url ||
            (
              Boolean(
                session.zoom_meeting_id,
              ) &&
              !session.zoom_synced_at
            ),
        );

      return {
        source:
          "MAT production tutoring operations",

        readOnly: true,

        checkedAt:
          new Date().toISOString(),

        window: {
          hoursAhead,
          from:
            nowIso,
          to:
            futureIso,
        },

        counts: {
          upcomingPlanned:
            upcoming.length,

          pastStillPlannedReturned:
            pastPlanned.length,

          needsCloseOutReturned:
            needsCloseOut.length,

          meetingReadinessIssues:
            meetingReadinessIssues.length,

          unresolvedSessionRequests:
            requests.length,

          recentCompletedReturned:
            recentCompleted.length,
        },

        upcomingSessions:
          upcoming,

        pastPlannedScope: {
          definition:
            "All sessions currently returned with status planned and scheduled_for earlier than the snapshot time.",

          rowLimit:
            100,

          caution:
            "If the backlog exceeds 100 records, this result is truncated and must not be treated as a complete count.",
        },

        pastStillPlanned:
          pastPlanned,

        needsCloseOut,

        meetingReadinessIssues,

        unresolvedSessionRequests:
          requests.map(
            (request) => ({
              ...request,

              requestType:
                request.message.startsWith(
                  "SESSION CHANGE REQUEST",
                )
                  ? "change_request"
                  : "session_request",

              message:
                cleanText(
                  request.message,
                  1800,
                ),

              admin_note:
                cleanText(
                  request.admin_note,
                  1000,
                ),
            }),
          ),

        recentCompletedSessions:
          recentCompleted,
      };
    },
  });
}

function createStudentSuccessSnapshotTool(
  agentSlug: string,
) {
  return tool({
    name:
      "inspect_mat_student_success",

    description:
      "Read MAT's current active-student operational state. Returns active student records, tutoring engagements, recent session participation, understanding ratings, portal access state and unresolved support requests. This is read-only and is intended for engagement and intervention analysis.",

    parameters:
      z.object({
        studentLimit:
          z
            .number()
            .int()
            .min(1)
            .max(100),

        recentSessionLimit:
          z
            .number()
            .int()
            .min(1)
            .max(500),
      }),

    async execute({
      studentLimit,
      recentSessionLimit,
    }) {
      await assertMatAiToolPermission({
        agentSlug,
        toolKey:
          "student.read",
        requiredAccess:
          "read",
      });

      await assertMatAiToolPermission({
        agentSlug,
        toolKey:
          "session.read",
        requiredAccess:
          "read",
      });

      const supabase =
        createAdminClient();

      const [
        studentResponse,
        engagementResponse,
      ] =
        await Promise.all([
          supabase
            .from(
              "students",
            )
            .select(
              "id,name,status,academic_level,institution,programme,portal_enabled,auth_user_id,updated_at",
            )
            .eq(
              "status",
              "active",
            )
            .order(
              "updated_at",
              {
                ascending:
                  false,
              },
            )
            .limit(
              studentLimit,
            ),

          supabase
            .from(
              "tutoring_engagements",
            )
            .select(
              "id,student_id,tutor_id,subject,title,module,current_focus,frequency,session_duration_minutes,status,start_date,tutors(name)",
            )
            .eq(
              "status",
              "active",
            )
            .order(
              "created_at",
              {
                ascending:
                  false,
              },
            ),
        ]);

      throwQueryError(
        "Could not load active MAT students",
        studentResponse.error,
      );

      throwQueryError(
        "Could not load active MAT engagements",
        engagementResponse.error,
      );

      const students =
        studentResponse.data ||
        [];

      const studentIds =
        students.map(
          (student) =>
            student.id,
        );

      const activeStudentIdSet =
        new Set(
          studentIds,
        );

      const engagements =
        (
          engagementResponse.data ||
          []
        ).filter(
          (engagement) =>
            activeStudentIdSet.has(
              engagement.student_id,
            ),
        );

      const engagementIds =
        engagements.map(
          (engagement) =>
            engagement.id,
        );

      let sessions:
        Array<{
          id: string;
          engagement_id: string;
          scheduled_for:
            string | null;
          completed_at:
            string | null;
          duration_minutes:
            number | null;
          status: string;
          topic: string | null;
          understanding_rating:
            number | null;
        }> = [];

      if (
        engagementIds.length
      ) {
        const response =
          await supabase
            .from(
              "tutoring_sessions",
            )
            .select(
              "id,engagement_id,scheduled_for,completed_at,duration_minutes,status,topic,understanding_rating",
            )
            .in(
              "engagement_id",
              engagementIds,
            )
            .order(
              "scheduled_for",
              {
                ascending:
                  false,
                nullsFirst:
                  false,
              },
            )
            .limit(
              recentSessionLimit,
            );

        throwQueryError(
          "Could not load MAT student sessions",
          response.error,
        );

        sessions =
          response.data ||
          [];
      }

      let supportRequests:
        Array<{
          id: string;
          created_at: string;
          student_id:
            string | null;
          engagement_id:
            string | null;
          category: string;
          message: string;
          status: string;
          admin_note:
            string | null;
        }> = [];

      if (
        studentIds.length
      ) {
        const response =
          await supabase
            .from(
              "student_support_requests",
            )
            .select(
              "id,created_at,student_id,engagement_id,category,message,status,admin_note",
            )
            .in(
              "student_id",
              studentIds,
            )
            .neq(
              "status",
              "resolved",
            )
            .order(
              "created_at",
              {
                ascending:
                  false,
              },
            )
            .limit(200);

        throwQueryError(
          "Could not load MAT student support requests",
          response.error,
        );

        supportRequests =
          response.data ||
          [];
      }

      const engagementsByStudent =
        new Map<
          string,
          typeof engagements
        >();

      for (
        const engagement
        of engagements
      ) {
        const list =
          engagementsByStudent.get(
            engagement.student_id,
          ) || [];

        list.push(
          engagement,
        );

        engagementsByStudent.set(
          engagement.student_id,
          list,
        );
      }

      const studentByEngagement =
        new Map<
          string,
          string
        >();

      for (
        const engagement
        of engagements
      ) {
        studentByEngagement.set(
          engagement.id,
          engagement.student_id,
        );
      }

      const sessionsByStudent =
        new Map<
          string,
          typeof sessions
        >();

      for (
        const session
        of sessions
      ) {
        const studentId =
          studentByEngagement.get(
            session.engagement_id,
          );

        if (!studentId) {
          continue;
        }

        const list =
          sessionsByStudent.get(
            studentId,
          ) || [];

        list.push(
          session,
        );

        sessionsByStudent.set(
          studentId,
          list,
        );
      }

      const requestsByStudent =
        new Map<
          string,
          typeof supportRequests
        >();

      for (
        const request
        of supportRequests
      ) {
        if (
          !request.student_id
        ) {
          continue;
        }

        const list =
          requestsByStudent.get(
            request.student_id,
          ) || [];

        list.push(
          request,
        );

        requestsByStudent.set(
          request.student_id,
          list,
        );
      }

      const now =
        Date.now();

      const summaries =
        students.map(
          (student) => {
            const studentEngagements =
              engagementsByStudent.get(
                student.id,
              ) || [];

            const studentSessions =
              sessionsByStudent.get(
                student.id,
              ) || [];

            const studentRequests =
              requestsByStudent.get(
                student.id,
              ) || [];

            const statusCounts:
              Record<
                string,
                number
              > = {};

            for (
              const session
              of studentSessions
            ) {
              statusCounts[
                session.status
              ] =
                (
                  statusCounts[
                    session.status
                  ] || 0
                ) + 1;
            }

            const completed =
              studentSessions.filter(
                (session) =>
                  session.status ===
                  "completed",
              );

            const ratings =
              completed
                .map(
                  (session) =>
                    session.understanding_rating,
                )
                .filter(
                  (
                    value,
                  ): value is number =>
                    typeof value ===
                      "number" &&
                    Number.isFinite(
                      value,
                    ),
                );

            const averageUnderstanding =
              ratings.length
                ? Number(
                    (
                      ratings.reduce(
                        (
                          total,
                          value,
                        ) =>
                          total +
                          value,
                        0,
                      ) /
                      ratings.length
                    ).toFixed(
                      2,
                    ),
                  )
                : null;

            const pastCompleted =
              completed
                .filter(
                  (session) =>
                    session.completed_at,
                )
                .sort(
                  (
                    a,
                    b,
                  ) =>
                    new Date(
                      b.completed_at ||
                        0,
                    ).getTime() -
                    new Date(
                      a.completed_at ||
                        0,
                    ).getTime(),
                );

            const futurePlanned =
              studentSessions
                .filter(
                  (session) =>
                    session.status ===
                      "planned" &&
                    session.scheduled_for &&
                    new Date(
                      session.scheduled_for,
                    ).getTime() >=
                      now,
                )
                .sort(
                  (
                    a,
                    b,
                  ) =>
                    new Date(
                      a.scheduled_for ||
                        0,
                    ).getTime() -
                    new Date(
                      b.scheduled_for ||
                        0,
                    ).getTime(),
                );

            return {
              student: {
                id:
                  student.id,

                name:
                  student.name,

                academicLevel:
                  student.academic_level,

                institution:
                  student.institution,

                programme:
                  student.programme,

                portalEnabled:
                  student.portal_enabled,

                authenticatedPortal:
                  Boolean(
                    student.auth_user_id,
                  ),

                updatedAt:
                  student.updated_at,
              },

              activeEngagements:
                studentEngagements,

              recentSessionStatusCounts:
                statusCounts,

              completedSessionsInReturnedWindow:
                completed.length,

              averageUnderstanding,

              lastCompletedSessionAt:
                pastCompleted[0]
                  ?.completed_at ||
                null,

              nextPlannedSessionAt:
                futurePlanned[0]
                  ?.scheduled_for ||
                null,

              unresolvedSupportRequests:
                studentRequests.map(
                  (request) => ({
                    ...request,

                    message:
                      cleanText(
                        request.message,
                        1200,
                      ),

                    admin_note:
                      cleanText(
                        request.admin_note,
                        800,
                      ),
                  }),
                ),
            };
          },
        );

      return {
        source:
          "MAT production student operations",

        readOnly: true,

        checkedAt:
          new Date().toISOString(),

        counts: {
          activeStudentsReturned:
            students.length,

          activeEngagements:
            engagements.length,

          recentSessionsReturned:
            sessions.length,

          unresolvedSupportRequests:
            supportRequests.length,

          studentsWithoutActiveEngagement:
            summaries.filter(
              (item) =>
                item.activeEngagements
                  .length === 0,
            ).length,

          studentsWithoutPortalAccess:
            summaries.filter(
              (item) =>
                !item.student
                  .portalEnabled &&
                !item.student
                  .authenticatedPortal,
            ).length,
        },

        students:
          summaries,
      };
    },
  });
}

export function createClassOperationsReadTools(
  agentSlug: string,
) {
  return [
    createSessionOperationsSnapshotTool(
      agentSlug,
    ),
  ];
}

export function createStudentSuccessReadTools(
  agentSlug: string,
) {
  return [
    createStudentSuccessSnapshotTool(
      agentSlug,
    ),
  ];
}
