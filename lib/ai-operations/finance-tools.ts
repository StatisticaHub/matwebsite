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
  loadBusinessIntelligence,
  type AttributionRange,
  type AttributionGroup,
} from "@/lib/business-intelligence";

function compactGroup(
  group: AttributionGroup,
) {
  return {
    label:
      group.label,

    leads:
      group.leads,

    trials:
      group.trials,

    students:
      group.students,

    activeEngagements:
      group.activeEngagements,

    completedSessions:
      group.completedSessions,

    teachingMinutes:
      group.teachingMinutes,

    studentValue:
      group.studentValue,

    waivedValue:
      group.waivedValue,

    grossContribution:
      group.grossContribution,

    actualRevenue:
      group.actualRevenue,

    outstandingValue:
      group.outstandingValue,

    actualTutorPayouts:
      group.actualTutorPayouts,

    outstandingTutorPayouts:
      group.outstandingTutorPayouts,

    actualCashMargin:
      group.actualCashMargin,

    paidSessions:
      group.paidSessions,

    unpaidSessions:
      group.unpaidSessions,

    waivedSessions:
      group.waivedSessions,

    untrackedPaymentSessions:
      group.untrackedPaymentSessions,

    tutorPaidSessions:
      group.tutorPaidSessions,

    tutorUnpaidSessions:
      group.tutorUnpaidSessions,

    tutorNotApplicableSessions:
      group.tutorNotApplicableSessions,

    tutorUntrackedSessions:
      group.tutorUntrackedSessions,
  };
}

function createBusinessIntelligenceTool(
  agentSlug: string,
) {
  return tool({
    name:
      "inspect_mat_business_intelligence",

    description:
      "Read MAT's live lead-cohort business-intelligence and finance attribution summary using the same server-side calculations as the MAT admin Business Intelligence dashboard. The selected range filters leads by acquisition date; downstream students, engagements, sessions and finance are attributed to those leads and are not global operational counts or cash-flow-by-payment-date figures. Read-only. Does not alter finance records.",

    parameters:
      z.object({
        range:
          z.enum([
            "30",
            "90",
            "all",
          ]),

        groupLimit:
          z
            .number()
            .int()
            .min(1)
            .max(12),
      }),

    async execute({
      range,
      groupLimit,
    }) {
      await assertMatAiToolPermission({
        agentSlug,
        toolKey:
          "finance.read",
        requiredAccess:
          "read",
      });

      await assertMatAiToolPermission({
        agentSlug,
        toolKey:
          "analytics.read",
        requiredAccess:
          "read",
      });

      const intelligence =
        await loadBusinessIntelligence(
          range as AttributionRange,
        );

      return {
        source:
          "MAT production business intelligence",

        readOnly: true,

        checkedAt:
          new Date().toISOString(),

        leadCohort: {
          range:
            intelligence.range,

          rangeLabel:
            intelligence.rangeLabel,

          definition:
            "The range selects tutoring leads by lead creation date. Downstream students, engagements, completed sessions and finance values are attributed to those leads.",

          caution:
            "Do not interpret this as a global active-student count, a session-occurrence period, or a cash-flow period based on payment date.",
        },

        headline: {
          leads:
            intelligence.totals.leads,

          trials:
            intelligence.totals.trials,

          cohortConvertedStudents:
            intelligence.totals.students,

          attributedActiveStudents:
            intelligence.activeStudents,

          attributedActiveEngagements:
            intelligence.totals
              .activeEngagements,

          attributedCompletedSessions:
            intelligence.totals
              .completedSessions,

          attributedTeachingMinutes:
            intelligence.totals
              .teachingMinutes,

          trialCompleted:
            intelligence.trialCompleted,

          lostLeads:
            intelligence.lostLeads,

          medianDaysToStudent:
            intelligence.medianDaysToStudent,

          knownAcquisitionSources:
            intelligence
              .knownAcquisitionSources,
        },

        cohortFinance: {
          attributedExpectedStudentValue:
            intelligence.totals
              .studentValue,

          attributedWaivedValue:
            intelligence.totals
              .waivedValue,

          attributedExpectedGrossContribution:
            intelligence.totals
              .grossContribution,

          attributedActualRevenue:
            intelligence.totals
              .actualRevenue,

          attributedOutstandingStudentValue:
            intelligence.totals
              .outstandingValue,

          attributedActualTutorPayouts:
            intelligence.totals
              .actualTutorPayouts,

          attributedOutstandingTutorPayouts:
            intelligence.totals
              .outstandingTutorPayouts,

          attributedActualCashMargin:
            intelligence.totals
              .actualCashMargin,
        },

        cohortPaymentState: {
          paidSessions:
            intelligence.totals
              .paidSessions,

          unpaidSessions:
            intelligence.totals
              .unpaidSessions,

          waivedSessions:
            intelligence.totals
              .waivedSessions,

          untrackedPaymentSessions:
            intelligence.totals
              .untrackedPaymentSessions,

          tutorPaidSessions:
            intelligence.totals
              .tutorPaidSessions,

          tutorUnpaidSessions:
            intelligence.totals
              .tutorUnpaidSessions,

          tutorNotApplicableSessions:
            intelligence.totals
              .tutorNotApplicableSessions,

          tutorUntrackedSessions:
            intelligence.totals
              .tutorUntrackedSessions,
        },

        bySource:
          intelligence.bySource
            .slice(
              0,
              groupLimit,
            )
            .map(
              compactGroup,
            ),

        byCampaign:
          intelligence.byCampaign
            .slice(
              0,
              groupLimit,
            )
            .map(
              compactGroup,
            ),

        byLandingPage:
          intelligence.byLandingPage
            .slice(
              0,
              groupLimit,
            )
            .map(
              compactGroup,
            ),

        bySubject:
          intelligence.bySubject
            .slice(
              0,
              groupLimit,
            )
            .map(
              compactGroup,
            ),

        evidenceLimits: [
          "Values are calculated by MAT's existing Business Intelligence library.",
          "The selected range is a lead-acquisition cohort based on tutoring_leads.created_at.",
          "Downstream student, engagement, session and finance metrics are attributed to that lead cohort.",
          "Attributed active students are not the same as MAT's global currently active student count.",
          "Attributed completed sessions are not necessarily sessions that occurred inside the selected lead-acquisition date range.",
          "Actual receipts and payouts are genuine recorded cash amounts, but this view does not define the cohort range by payment date.",
          "Expected values based on rates are distinct from actual cash received or paid.",
          "Empty currency maps mean no monetary amount was reported for that cohort; they must not automatically be described as a numeric zero.",
          "The tool intentionally omits individual lead-level facts from the AI response.",
          "This tool does not reconcile, modify or classify finance records.",
        ],
      };
    },
  });
}

export function createFinanceBiReadTools(
  agentSlug: string,
) {
  return [
    createBusinessIntelligenceTool(
      agentSlug,
    ),
  ];
}
