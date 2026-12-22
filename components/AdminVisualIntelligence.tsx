import Link from "next/link";

import {
  loadBusinessIntelligence,
  type CurrencyTotals,
} from "@/lib/business-intelligence";
import { createAdminClient } from "@/lib/supabase/admin";

function moneyTotals(
  totals: CurrencyTotals | null | undefined,
) {
  if (!totals) return "—";

  const entries = Object.entries(totals)
    .filter(([, value]) => Math.abs(value) >= 0.005)
    .sort(([a], [b]) => a.localeCompare(b));

  if (!entries.length) {
    return "—";
  }

  return entries
    .map(([currency, amount]) => {
      try {
        return new Intl.NumberFormat(
          "en-GB",
          {
            style: "currency",
            currency,
            maximumFractionDigits: 0,
          },
        ).format(amount);
      } catch {
        return `${currency} ${amount.toFixed(0)}`;
      }
    })
    .join(" · ");
}

function percentage(
  value: number,
  maximum: number,
) {
  if (!maximum) return 0;

  return Math.max(
    0,
    Math.min(
      100,
      (value / maximum) * 100,
    ),
  );
}

function ukDateKey(
  value: Date | string,
) {
  const date =
    typeof value === "string"
      ? new Date(value)
      : value;

  const parts =
    new Intl.DateTimeFormat(
      "en-CA",
      {
        timeZone:
          "Europe/London",
        year: "numeric",
        month: "2-digit",
        day: "2-digit",
      },
    ).formatToParts(date);

  const map =
    Object.fromEntries(
      parts
        .filter(
          (part) =>
            part.type !==
            "literal",
        )
        .map(
          (part) => [
            part.type,
            part.value,
          ],
        ),
    );

  return `${map.year}-${map.month}-${map.day}`;
}

function dayLabel(
  value: Date,
) {
  return new Intl.DateTimeFormat(
    "en-GB",
    {
      timeZone:
        "Europe/London",
      weekday: "short",
      day: "numeric",
    },
  ).format(value);
}

export default async function AdminVisualIntelligence() {
  const supabase =
    createAdminClient();

  const now =
    new Date();

  const nowIso =
    now.toISOString();

  const sevenDaysLater =
    new Date(
      now.getTime() +
        7 *
          24 *
          60 *
          60 *
          1000,
    );

  const sevenDaysAgo =
    new Date(
      now.getTime() -
        7 *
          24 *
          60 *
          60 *
          1000,
    );

  const activeLeadStatuses = [
    "new",
    "contacted",
    "matching",
    "tutor_assigned",
    "booked",
    "ongoing",
  ];

  const [
    businessResult,
    sessionsResult,
    aiTasksResult,
    supportResult,
    approvalResult,
    followUpResult,
  ] = await Promise.all([
    loadBusinessIntelligence(
      "90",
    )
      .then((data) => ({
        data,
        error: null,
      }))
      .catch((error) => ({
        data: null,
        error,
      })),

    supabase
      .from(
        "tutoring_sessions",
      )
      .select(
        "id,scheduled_for,status",
      )
      .gte(
        "scheduled_for",
        nowIso,
      )
      .lt(
        "scheduled_for",
        sevenDaysLater.toISOString(),
      )
      .in(
        "status",
        [
          "planned",
          "completed",
        ],
      )
      .order(
        "scheduled_for",
        {
          ascending: true,
        },
      )
      .limit(1000),

    supabase
      .from("mat_ai_tasks")
      .select(
        "id,status,created_at",
      )
      .gte(
        "created_at",
        sevenDaysAgo.toISOString(),
      )
      .order(
        "created_at",
        {
          ascending: false,
        },
      )
      .limit(1000),

    supabase
      .from(
        "student_support_requests",
      )
      .select(
        "id",
        {
          count: "exact",
          head: true,
        },
      )
      .in(
        "status",
        [
          "new",
          "in_progress",
        ],
      ),

    supabase
      .from("mat_ai_tasks")
      .select(
        "id",
        {
          count: "exact",
          head: true,
        },
      )
      .eq(
        "status",
        "waiting_approval",
      ),

    supabase
      .from(
        "tutoring_leads",
      )
      .select(
        "id",
        {
          count: "exact",
          head: true,
        },
      )
      .lt(
        "next_follow_up_at",
        nowIso,
      )
      .in(
        "status",
        activeLeadStatuses,
      ),
  ]);

  const business =
    businessResult.data;

  const totals =
    business?.totals;

  const funnel = [
    {
      label: "Leads",
      value:
        totals?.leads || 0,
    },
    {
      label: "Trials",
      value:
        totals?.trials || 0,
    },
    {
      label: "Converted",
      value:
        totals?.students || 0,
    },
    {
      label: "Active cohort",
      value:
        totals
          ?.activeEngagements ||
        0,
    },
  ];

  const funnelMaximum =
    Math.max(
      funnel[0]?.value || 0,
      1,
    );

  const sessions =
    sessionsResult.error
      ? []
      : sessionsResult.data ||
        [];

  const dayBuckets =
    Array.from(
      {
        length: 7,
      },
      (_, index) => {
        const day =
          new Date(
            now.getTime() +
              index *
                24 *
                60 *
                60 *
                1000,
          );

        return {
          key: ukDateKey(day),
          label:
            dayLabel(day),
          count: 0,
        };
      },
    );

  const sessionMap =
    new Map(
      dayBuckets.map(
        (day) => [
          day.key,
          day,
        ],
      ),
    );

  for (
    const session
    of sessions
  ) {
    if (
      !session.scheduled_for
    ) {
      continue;
    }

    const key =
      ukDateKey(
        session.scheduled_for,
      );

    const bucket =
      sessionMap.get(key);

    if (bucket) {
      bucket.count += 1;
    }
  }

  const maximumSessions =
    Math.max(
      ...dayBuckets.map(
        (day) =>
          day.count,
      ),
      1,
    );

  const aiTasks =
    aiTasksResult.error
      ? []
      : aiTasksResult.data ||
        [];

  const activeAiStatuses =
    new Set([
      "queued",
      "planning",
      "assigned",
      "in_progress",
    ]);

  const activeAi =
    aiTasks.filter(
      (task) =>
        activeAiStatuses.has(
          task.status,
        ),
    ).length;

  const completedAi =
    aiTasks.filter(
      (task) =>
        task.status ===
        "completed",
    ).length;

  const blockedAi =
    aiTasks.filter(
      (task) =>
        task.status ===
          "blocked" ||
        task.status ===
          "failed",
    ).length;

  const waitingAi =
    aiTasks.filter(
      (task) =>
        task.status ===
        "waiting_approval",
    ).length;

  const openSupport =
    supportResult.error
      ? 0
      : supportResult.count ||
        0;

  const waitingApproval =
    approvalResult.error
      ? 0
      : approvalResult.count ||
        0;

  const overdueFollowUps =
    followUpResult.error
      ? 0
      : followUpResult.count ||
        0;

  const attentionTotal =
    openSupport +
    waitingApproval +
    overdueFollowUps +
    blockedAi;

  const hasFinanceActivity =
    Boolean(
      totals?.completedSessions ||
        Object.values(
          totals?.actualRevenue || {},
        ).some((value) => Math.abs(value) >= 0.005) ||
        Object.values(
          totals?.actualTutorPayouts || {},
        ).some((value) => Math.abs(value) >= 0.005) ||
        Object.values(
          totals?.outstandingValue || {},
        ).some((value) => Math.abs(value) >= 0.005),
    );

  return (
    <section
      className="admin-visual-intelligence"
      aria-label="MAT visual intelligence"
    >
      <div className="admin-visual-section-head">
        <div>
          <span className="admin-eyebrow">
            Visual intelligence
          </span>

          <h2>
            Understand MAT at a glance
          </h2>

          <p>
            Live operational signals,
            simplified into the few
            charts and indicators that
            matter most.
          </p>
        </div>

        <Link
          href="/admin/business-intelligence"
          className="admin-secondary-button"
        >
          Full business intelligence
        </Link>
      </div>

      <div className="admin-visual-grid">
        <section className="admin-panel admin-visual-card admin-funnel-card">
          <div className="admin-visual-card-head">
            <div>
              <span>
                Last 90 days
              </span>

              <h3>
                Student funnel
              </h3>
            </div>

            <Link href="/admin/business-intelligence">
              Details →
            </Link>
          </div>

          <div className="admin-owner-funnel">
            {funnel.map(
              (step) => (
                <div
                  key={
                    step.label
                  }
                  className="admin-owner-funnel-row"
                >
                  <div className="admin-owner-funnel-label">
                    <span>
                      {
                        step.label
                      }
                    </span>

                    <strong>
                      {
                        step.value
                      }
                    </strong>
                  </div>

                  <div className="admin-owner-funnel-track">
                    <i
                      style={{
                        width:
                          `${percentage(
                            step.value,
                            funnelMaximum,
                          )}%`,
                      }}
                    />
                  </div>
                </div>
              ),
            )}
          </div>

          <div className="admin-visual-footnote">
            Conversion for leads created during this
            90-day cohort: enquiry → trial → student →
            active tutoring.
          </div>
        </section>

        <section className="admin-panel admin-visual-card">
          <div className="admin-visual-card-head">
            <div>
              <span>
                Teaching
              </span>

              <h3>
                Next 7 days
              </h3>
            </div>

            <Link href="/admin/sessions">
              Sessions →
            </Link>
          </div>

          {sessions.length ? (
            <>
              <div className="admin-session-chart">
                {dayBuckets.map(
                  (day) => (
                    <div
                      key={day.key}
                      className="admin-session-chart-column"
                    >
                      <div className="admin-session-chart-value">
                        {day.count}
                      </div>

                      <div className="admin-session-chart-track">
                        <i
                          style={{
                            height:
                              `${Math.max(
                                day.count
                                  ? 12
                                  : 2,
                                percentage(
                                  day.count,
                                  maximumSessions,
                                ),
                              )}%`,
                          }}
                        />
                      </div>

                      <small>
                        {day.label}
                      </small>
                    </div>
                  ),
                )}
              </div>

              <div className="admin-visual-footnote">
                {sessions.length} planned session
                {sessions.length === 1 ? "" : "s"} across
                the next seven days.
              </div>
            </>
          ) : (
            <div className="admin-visual-empty">
              <strong>No sessions planned</strong>
              <span>
                Nothing is currently scheduled during the
                next seven days.
              </span>
            </div>
          )}
        </section>

        <section className="admin-panel admin-visual-card">
          <div className="admin-visual-card-head">
            <div>
              <span>
                Autonomous operations
              </span>

              <h3>
                AI Team
              </h3>
            </div>

            <Link href="/admin/ai-operations">
              Open team →
            </Link>
          </div>

          <div className="admin-ai-status-grid">
            <div className="is-working">
              <strong>
                {activeAi}
              </strong>
              <span>
                Working
              </span>
            </div>

            <div className="is-complete">
              <strong>
                {completedAi}
              </strong>
              <span>
                Completed · 7d
              </span>
            </div>

            <div className="is-waiting">
              <strong>
                {waitingAi}
              </strong>
              <span>
                Waiting
              </span>
            </div>

            <div
              className={
                blockedAi
                  ? "is-problem"
                  : ""
              }
            >
              <strong>
                {blockedAi}
              </strong>
              <span>
                Blocked / failed
              </span>
            </div>
          </div>

          <div className="admin-visual-footnote">
            Based on MAT AI tasks
            created during the last
            seven days.
          </div>
        </section>

        <section
          className={`admin-panel admin-visual-card admin-attention-card ${
            attentionTotal
              ? "has-attention"
              : "is-clear"
          }`}
        >
          <div className="admin-visual-card-head">
            <div>
              <span>
                Owner attention
              </span>

              <h3>
                Needs attention
              </h3>
            </div>

            <strong className="admin-attention-total">
              {attentionTotal}
            </strong>
          </div>

          <div className="admin-attention-list">
            <Link href="/admin/follow-ups">
              <span>
                Overdue lead follow-ups
              </span>
              <strong>
                {
                  overdueFollowUps
                }
              </strong>
            </Link>

            <Link href="/admin/requests">
              <span>
                Open student requests
              </span>
              <strong>
                {
                  openSupport
                }
              </strong>
            </Link>

            <Link href="/admin/ai-operations">
              <span>
                AI approvals
              </span>
              <strong>
                {
                  waitingApproval
                }
              </strong>
            </Link>

            <Link href="/admin/ai-operations">
              <span>
                AI problems
              </span>
              <strong>
                {blockedAi}
              </strong>
            </Link>
          </div>

          {!attentionTotal && (
            <div className="admin-visual-clear">
              No immediate owner
              action is currently
              flagged.
            </div>
          )}
        </section>
      </div>

      <section className="admin-panel admin-business-strip">
        <div className="admin-business-strip-head">
          <div>
            <span className="admin-eyebrow">
              Business snapshot
            </span>

            <h3>
              Money and delivery ·
              last 90 days
            </h3>
          </div>

          <Link href="/admin/business-intelligence">
            Full breakdown →
          </Link>
        </div>

        {hasFinanceActivity ? (
          <div className="admin-business-strip-grid">
            <div>
              <span>Revenue received</span>
              <strong>
                {moneyTotals(totals?.actualRevenue)}
              </strong>
              <small>Recorded payments</small>
            </div>

            <div>
              <span>Tutor payouts</span>
              <strong>
                {moneyTotals(totals?.actualTutorPayouts)}
              </strong>
              <small>Recorded as paid</small>
            </div>

            <div>
              <span>Net cash retained</span>
              <strong>
                {moneyTotals(totals?.actualCashMargin)}
              </strong>
              <small>Revenue minus payouts</small>
            </div>

            <div>
              <span>Student outstanding</span>
              <strong>
                {moneyTotals(totals?.outstandingValue)}
              </strong>
              <small>Expected unpaid value</small>
            </div>

            <div>
              <span>Completed sessions</span>
              <strong>
                {totals?.completedSessions || 0}
              </strong>
              <small>Delivered teaching</small>
            </div>
          </div>
        ) : (
          <div className="admin-visual-empty admin-business-empty">
            <strong>No recorded finance activity</strong>
            <span>
              Revenue, payouts and delivery will appear here
              once completed sessions and payments are recorded.
            </span>
          </div>
        )}

        {businessResult.error && (
          <div className="admin-visual-data-warning">
            Business snapshot
            could not be loaded.
            The rest of the
            dashboard remains
            available.
          </div>
        )}
      </section>
    </section>
  );
}
