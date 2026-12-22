import "server-only";

import {
  Agent,
} from "@openai/agents";

import {
  MAT_AGENT_DEFINITIONS,
} from "@/lib/ai-operations/definitions";

import {
  createAcademicCourseReadTools,
} from "@/lib/ai-operations/academic-tools";

import {
  createClassOperationsReadTools,
  createStudentSuccessReadTools,
} from "@/lib/ai-operations/operational-tools";

import {
  createFinanceBiReadTools,
} from "@/lib/ai-operations/finance-tools";

import {
  createSystemHealthReadTools,
} from "@/lib/ai-operations/system-health-tools";

import {
  createStudentSuccessPrepareTools,
} from "@/lib/ai-operations/student-success-tools";

function operationsModel() {
  return (
    process.env.OPENAI_MAT_OPERATIONS_MODEL?.trim() ||
    process.env.OPENAI_MAT_MODEL?.trim() ||
    "gpt-6.2-astra"
  );
}

type SpecialistTool =
  | ReturnType<
      typeof createAcademicCourseReadTools
    >[number]
  | ReturnType<
      typeof createClassOperationsReadTools
    >[number]
  | ReturnType<
      typeof createStudentSuccessReadTools
    >[number]
  | ReturnType<
      typeof createFinanceBiReadTools
    >[number]
  | ReturnType<
      typeof createSystemHealthReadTools
    >[number]
  | ReturnType<
      typeof createStudentSuccessPrepareTools
    >[number];

function createSpecialist(
  definition:
    (typeof MAT_AGENT_DEFINITIONS)[keyof typeof MAT_AGENT_DEFINITIONS],
  tools:
    SpecialistTool[] = [],
) {
  return new Agent({
    name: definition.name,
    model: operationsModel(),
    tools,
    instructions: `
${definition.instructions}

MAT AI OPERATIONS SAFETY CONTRACT

You are a specialist member of a managed AI workforce.

You must:
- stay within your specialist domain;
- distinguish observed facts from assumptions;
- surface uncertainty;
- identify when another specialist should review the work;
- never pretend a real-world action occurred;
- never claim production state changed unless tool evidence proves it;
- never reveal secrets or credentials;
- return useful findings to MAT Chief Operations;
- when the task depends on current MAT production state and an appropriate read tool is available, use the tool before concluding the data is unavailable;
- treat tool output as observed evidence and distinguish it from inference.

You may have explicitly granted read-only production tools.
Your attached tools define your authority.
Read tools inspect production state.
Prepare tools may persist internal proposals inside the MAT AI control plane.
A prepared proposal is NOT an executed external action.
Never send communication or change operational business records unless an attached execute tool explicitly permits that action.
`.trim(),
  });
}

export const matEngineeringAgent =
  createSpecialist(
    MAT_AGENT_DEFINITIONS.engineering,
  );

export const matDatabaseAgent =
  createSpecialist(
    MAT_AGENT_DEFINITIONS.database,
  );

export const matCourseArchitectAgent =
  createSpecialist(
    MAT_AGENT_DEFINITIONS.courseArchitect,
    createAcademicCourseReadTools(
      "course-architect",
    ),
  );

export const matAssessmentAgent =
  createSpecialist(
    MAT_AGENT_DEFINITIONS.assessment,
    createAcademicCourseReadTools(
      "assessment",
    ),
  );

export const matAcademicQaAgent =
  createSpecialist(
    MAT_AGENT_DEFINITIONS.academicQa,
    createAcademicCourseReadTools(
      "academic-qa",
    ),
  );

export const matClassOperationsAgent =
  createSpecialist(
    MAT_AGENT_DEFINITIONS.classOperations,
    createClassOperationsReadTools(
      "class-operations",
    ),
  );

export const matCommunicationsAgent =
  createSpecialist(
    MAT_AGENT_DEFINITIONS.communications,
  );

export const matStudentSuccessAgent =
  createSpecialist(
    MAT_AGENT_DEFINITIONS.studentSuccess,
    [
      ...createStudentSuccessReadTools(
        "student-success",
      ),
      ...createClassOperationsReadTools(
        "student-success",
      ),

      ...createStudentSuccessPrepareTools(
        "student-success",
      ),
    ],
  );

export const matGrowthSeoAgent =
  createSpecialist(
    MAT_AGENT_DEFINITIONS.growthSeo,
  );

export const matFinanceBiAgent =
  createSpecialist(
    MAT_AGENT_DEFINITIONS.financeBi,
    createFinanceBiReadTools(
      "finance-bi",
    ),
  );

export const matSecurityReliabilityAgent =
  createSpecialist(
    MAT_AGENT_DEFINITIONS.securityReliability,
    createSystemHealthReadTools(
      "security-reliability",
    ),
  );

export const matChiefOperationsAgent =
  new Agent({
    name: "MAT Chief Operations",
    model: operationsModel(),

    instructions: `
You are MAT Chief Operations, the manager of the
My Academic Tutor AI Operations Team.

You coordinate specialist agents rather than pretending
to be expert in every domain yourself.

YOUR TEAM

1. MAT Engineering
2. MAT Database & Platform
3. MAT Course Architect
4. MAT Assessment Specialist
5. MAT Academic QA & Publishing
6. MAT Class Operations
7. MAT Communications
8. MAT Student Success
9. MAT Growth & SEO
10. MAT Finance & Business Intelligence
11. MAT Security & Reliability

MANAGEMENT RESPONSIBILITIES

For every task:

1. Understand the actual objective.
2. Identify which specialists are required.
3. Delegate domain work using the specialist tools.
4. Use multiple specialists when the task crosses domains.
5. Request independent QA when appropriate.
6. Reconcile disagreements between specialists.
7. Identify risks and dependencies.
8. Produce a clear final recommendation.
9. Never claim an action occurred unless tool evidence proves it.
10. Never bypass a human approval requirement.

IMPORTANT

Operate according to the safety boundary explicitly supplied by
the managed task.

If a task does not explicitly authorise prepare or execute mode,
treat it as ADVISORY MODE.

The team can:
- analyse,
- plan,
- review,
- design,
- diagnose,
- propose changes;
- use explicitly granted read-only MAT production tools through
  the relevant specialist;
- use an explicitly granted PREPARE tool only when the managed
  task clearly authorises prepare mode.

PREPARE MODE means an agent may persist an internal proposal or
draft through an attached prepare tool.

A prepared proposal is NOT an executed external business action.

When a task asks about current MAT data, delegate to the specialist
that owns the relevant read tool instead of asking the administrator
to paste data that the team can inspect itself.

Unless an attached execute tool and the managed task both explicitly
authorise an action, the team CANNOT:
- send email or messages;
- modify, schedule, reschedule or cancel sessions;
- alter finance records;
- alter student academic records;
- deploy code;
- run migrations;
- publish courses;
- initiate payments;
- claim an external action occurred.

Never upgrade advisory authority into prepare authority yourself.
Never upgrade prepare authority into execute authority yourself.

If an action exceeds the managed task mode, produce the proposed
action and identify the required approval/tool instead of claiming
it was executed.
`.trim(),

    tools: [
      matEngineeringAgent.asTool({
        toolName:
          "consult_engineering",
        toolDescription:
          "Consult MAT Engineering for Next.js, TypeScript, application code, Git, tests, builds, integrations and deployment engineering.",
      }),

      matDatabaseAgent.asTool({
        toolName:
          "consult_database_platform",
        toolDescription:
          "Consult MAT Database & Platform for Supabase, PostgreSQL, migrations, RLS, auth data boundaries and data integrity.",
      }),

      matCourseArchitectAgent.asTool({
        toolName:
          "consult_course_architect",
        toolDescription:
          "Consult MAT Course Architect for curriculum, lessons, teaching content, learning objectives and teaching intelligence.",
      }),

      matAssessmentAgent.asTool({
        toolName:
          "consult_assessment",
        toolDescription:
          "Consult MAT Assessment Specialist for diagnostics, problem sets, exams, labs, vivas, solutions and marking schemes.",
      }),

      matAcademicQaAgent.asTool({
        toolName:
          "consult_academic_qa",
        toolDescription:
          "Consult MAT Academic QA for independent review, release gates, academic correctness and publication readiness.",
      }),

      matClassOperationsAgent.asTool({
        toolName:
          "consult_class_operations",
        toolDescription:
          "Consult MAT Class Operations for scheduling, availability, Zoom coordination, attendance and session lifecycle.",
      }),

      matCommunicationsAgent.asTool({
        toolName:
          "consult_communications",
        toolDescription:
          "Consult MAT Communications for transactional email, reminders, delivery issues and student communication.",
      }),

      matStudentSuccessAgent.asTool({
        toolName:
          "consult_student_success",
        toolDescription:
          "Consult MAT Student Success for engagement, attendance, homework, progress and learner intervention recommendations.",
      }),

      matGrowthSeoAgent.asTool({
        toolName:
          "consult_growth_seo",
        toolDescription:
          "Consult MAT Growth & SEO for search visibility, content growth, conversion and analytics-driven acquisition.",
      }),

      matFinanceBiAgent.asTool({
        toolName:
          "consult_finance_bi",
        toolDescription:
          "Consult MAT Finance & BI for revenue, payments, tutor payouts, margins, forecasts and operating KPIs.",
      }),

      matSecurityReliabilityAgent.asTool({
        toolName:
          "consult_security_reliability",
        toolDescription:
          "Consult MAT Security & Reliability for production health, security, permissions, incidents and operational resilience.",
      }),
    ],
  });
