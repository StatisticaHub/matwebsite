import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  decideMatAiPreparationApproval,
  runApprovedMatAiPreparation,
  submitMatAiCommand,
} from "@/app/admin/ai-operations-actions";

import {
  loadMatWorkBacklog,
} from "@/lib/ai-operations/work-engine";

import styles from "./ai-operations.module.css";

export const metadata = {
  title: "AI Team · MAT Admin",
};

export const dynamic =
  "force-dynamic";

type SearchParams =
  Promise<{
    submitted?: string;
    error?: string;
  }>;

type AgentRow = {
  id: string;
  slug: string;
  name: string;
  department: string;
  status: string;
  risk_ceiling: string;
  is_manager: boolean;
};

type TaskRow = {
  id: string;
  title: string;
  task_type: string;
  status: string;
  priority: string;
  risk_level: string;
  approval_required: boolean;
  result:
    | {
        output?: string;
        specialists?: Array<
          | string
          | {
              slug?: string;
              name?: string;
            }
        >;
      }
    | null;
  error: string | null;
  created_at: string;
  started_at: string | null;
  completed_at: string | null;
};

type ApprovalRow = {
  id: string;
  action_key: string;
  summary: string;
  risk_level: string;
  status: string;
  created_at: string;
};

type PreparationApprovalRow = {
  id: string;
  task_id: string;
  action_key: string;
  summary: string;
  risk_level: string;
  status: string;

  decided_by_email:
    string | null;

  decision_note:
    string | null;

  decided_at:
    string | null;

  proposed_action:
    unknown;

  created_at: string;
};

type ScheduleRow = {
  id: string;
  name: string;
  description: string | null;
  timezone: string;
  active: boolean;
  next_run_at: string | null;
};

type WorkBacklogRow = {
  id: string;
  title: string;
  description: string;
  domain: string;
  status: string;
  priority: string;
  priority_score: number;
  risk_level: string;
  approval_required: boolean;
  discovered_at: string;
  next_review_at: string | null;
  assigned_agent:
    | {
        id: string;
        slug: string;
        name: string;
        department: string;
      }
    | null;
};

const activeTaskStatuses =
  new Set([
    "queued",
    "planning",
    "assigned",
    "in_progress",
  ]);

const problemTaskStatuses =
  new Set([
    "blocked",
    "failed",
  ]);

function asRecord(
  value: unknown,
): Record<string, unknown> {
  if (
    !value ||
    typeof value !==
      "object" ||
    Array.isArray(
      value,
    )
  ) {
    return {};
  }

  return value as
    Record<string, unknown>;
}

function isSupportedSessionReadPreparation(
  approval:
    PreparationApprovalRow,
) {
  if (
    approval.action_key !==
    "work.prepare"
  ) {
    return false;
  }

  const proposed =
    asRecord(
      approval.proposed_action,
    );

  return (
    proposed.action_type ===
      "internal_work_preparation" &&
    proposed.assigned_agent_slug ===
      "class-operations" &&
    proposed.required_tool ===
      "session.read" &&
    proposed.required_access ===
      "read" &&
    proposed.preparation_kind ===
      "investigation"
  );
}

function formatDate(
  value: string | null,
) {
  if (!value) {
    return "—";
  }

  return new Intl.DateTimeFormat(
    "en-GB",
    {
      dateStyle: "medium",
      timeStyle: "short",
      timeZone:
        "Europe/London",
    },
  ).format(
    new Date(value),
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

function specialistsFor(
  task: TaskRow,
) {
  const specialists =
    task.result?.specialists;

  if (
    !Array.isArray(
      specialists,
    )
  ) {
    return [];
  }

  return Array.from(
    new Set(
      specialists
        .map((item) => {
          if (
            typeof item ===
            "string"
          ) {
            return item;
          }

          return (
            item.name ||
            item.slug ||
            ""
          );
        })
        .filter(Boolean),
    ),
  );
}

function outputFor(
  task: TaskRow,
) {
  const output =
    task.result?.output;

  if (
    typeof output !==
    "string"
  ) {
    return null;
  }

  return output;
}

function stripMarkdown(
  value: string,
) {
  return value
    .replace(
      /`([^`]+)`/g,
      "$1",
    )
    .replace(
      /\*\*([^*]+)\*\*/g,
      "$1",
    )
    .replace(
      /^#+\s+/,
      "",
    )
    .trim();
}

function overallFor(
  output: string | null,
) {
  if (!output) {
    return null;
  }

  const line =
    output
      .split("\n")
      .map(
        (item) =>
          item.trim(),
      )
      .find(
        (item) =>
          item
            .toLowerCase()
            .includes(
              "overall status",
            ),
      );

  return line
    ? stripMarkdown(line)
    : null;
}

function actionsFor(
  output: string | null,
) {
  if (!output) {
    return [];
  }

  return output
    .split("\n")
    .map(
      (line) =>
        line.trim(),
    )
    .filter(
      (line) =>
        /^\d+\.\s+/.test(
          line,
        ),
    )
    .slice(0, 4)
    .map(
      (line) =>
        stripMarkdown(
          line.replace(
            /^\d+\.\s+/,
            "",
          ),
        ),
    );
}

function isValidationTask(
  task: TaskRow,
) {
  const value =
    `${task.task_type} ${task.title}`.toLowerCase();

  return (
    value.includes(
      "controlled_",
    ) ||
    value.includes(
      "validation",
    ) ||
    value.includes(
      "retest",
    ) ||
    value.includes(
      "concurrency",
    ) ||
    value.includes(
      "test student",
    )
  );
}

function statusLabel(
  status: string,
) {
  return status
    .replaceAll(
      "_",
      " ",
    )
    .replace(
      /\b\w/g,
      (letter) =>
        letter.toUpperCase(),
    );
}

export default async function AiOperationsPage({
  searchParams,
}: {
  searchParams: SearchParams;
}) {
  const params =
    await searchParams;

  const supabase =
    createAdminClient();

  const [
    agentsResponse,
    tasksResponse,
    approvalsResponse,
    preparationApprovalsResponse,
    schedulesResponse,
    taskCountResponse,
    runCountResponse,
  ] = await Promise.all([
    supabase
      .from("mat_ai_agents")
      .select(
        "id,slug,name,department,status,risk_ceiling,is_manager",
      )
      .order(
        "is_manager",
        {
          ascending: false,
        },
      )
      .order(
        "department",
        {
          ascending: true,
        },
      )
      .order(
        "name",
        {
          ascending: true,
        },
      ),

    supabase
      .from("mat_ai_tasks")
      .select(
        "id,title,task_type,status,priority,risk_level,approval_required,result,error,created_at,started_at,completed_at",
      )
      .order(
        "created_at",
        {
          ascending: false,
        },
      )
      .limit(30),

    supabase
      .from("mat_ai_approvals")
      .select(
        "id,action_key,summary,risk_level,status,created_at",
      )
      .eq(
        "status",
        "pending",
      )
      .order(
        "created_at",
        {
          ascending: false,
        },
      )
      .limit(10),

    supabase
      .from("mat_ai_approvals")
      .select(
        "id,task_id,action_key,summary,risk_level,status,decided_by_email,decision_note,decided_at,proposed_action,created_at",
      )
      .eq(
        "action_key",
        "work.prepare",
      )
      .order(
        "created_at",
        {
          ascending: false,
        },
      )
      .limit(20),

    supabase
      .from("mat_ai_schedules")
      .select(
        "id,name,description,timezone,active,next_run_at",
      )
      .eq(
        "active",
        true,
      )
      .order(
        "next_run_at",
        {
          ascending: true,
          nullsFirst: false,
        },
      )
      .limit(10),

    supabase
      .from("mat_ai_tasks")
      .select(
        "id",
        {
          count: "exact",
          head: true,
        },
      ),

    supabase
      .from("mat_ai_runs")
      .select(
        "id",
        {
          count: "exact",
          head: true,
        },
      ),
  ]);

  const firstError =
    agentsResponse.error ||
    tasksResponse.error ||
    approvalsResponse.error ||
    preparationApprovalsResponse.error ||
    schedulesResponse.error ||
    taskCountResponse.error ||
    runCountResponse.error;

  if (firstError) {
    throw new Error(
      `Could not load MAT AI Team: ${firstError.message}`,
    );
  }

  const agents =
    (agentsResponse.data ||
      []) as AgentRow[];

  const tasks =
    (tasksResponse.data ||
      []) as TaskRow[];

  const approvals =
    (approvalsResponse.data ||
      []) as ApprovalRow[];

  const preparationApprovals =
    (preparationApprovalsResponse.data ||
      []) as unknown as
      PreparationApprovalRow[];

  const tasksById =
    new Map(
      tasks.map(
        (task) => [
          task.id,
          task,
        ],
      ),
    );

  const schedules =
    (schedulesResponse.data ||
      []) as ScheduleRow[];

  const backlog =
    await loadMatWorkBacklog(
      50,
    ) as unknown as
      WorkBacklogRow[];

  const activeAgents =
    agents.filter(
      (agent) =>
        agent.status ===
        "active",
    ).length;

  const activeTasks =
    tasks.filter(
      (task) =>
        activeTaskStatuses.has(
          task.status,
        ),
    );

  const problemTasks =
    tasks.filter(
      (task) =>
        problemTaskStatuses.has(
          task.status,
        ),
    );

  const today =
    ukDateKey(
      new Date(),
    );

  const completedToday =
    tasks.filter(
      (task) =>
        task.status ===
          "completed" &&
        Boolean(
          task.completed_at,
        ) &&
        ukDateKey(
          task.completed_at as string,
        ) === today,
    );

  const latestDaily =
    tasks.find(
      (task) =>
        task.task_type ===
        "scheduled_daily_operations",
    ) || null;

  const dailyOutput =
    latestDaily
      ? outputFor(
          latestDaily,
        )
      : null;

  const dailyOverall =
    overallFor(
      dailyOutput,
    );

  const dailyActions =
    actionsFor(
      dailyOutput,
    );

  const recentCompleted =
    tasks
      .filter(
        (task) =>
          task.status ===
            "completed" &&
          !isValidationTask(
            task,
          ),
      )
      .slice(0, 6);

  const manager =
    agents.find(
      (agent) =>
        agent.is_manager,
    );

  const specialists =
    agents.filter(
      (agent) =>
        !agent.is_manager,
    );

  return (
    <div
      className={`admin-page ${styles.page}`}
    >
      <header
        className={`admin-page-head ${styles.hero}`}
      >
        <div
          className={
            styles.heroCopy
          }
        >
          <span className="admin-eyebrow">
            Autonomous workforce
          </span>

          <h1>
            AI Team
          </h1>

          <p>
            Give MAT a goal, see
            what the team is doing,
            review important
            findings and step in
            only when a human
            decision is needed.
          </p>
        </div>

        <div
          className={
            styles.modeBadge
          }
        >
          <span
            className={
              styles.modeDot
            }
          />

          Command mode:
          Advisory
        </div>
      </header>

      {params.submitted ? (
        <div
          className={`${styles.notice} ${styles.success}`}
        >
          Task completed and
          recorded by the AI Team.
        </div>
      ) : null}

      {params.error ? (
        <div
          className={`${styles.notice} ${styles.error}`}
        >
          {params.error}
        </div>
      ) : null}

      <section
        className={`admin-panel ${styles.commandPanel}`}
      >
        <div
          className={
            styles.commandHead
          }
        >
          <div>
            <span
              className={
                styles.kicker
              }
            >
              Chief Operations
            </span>

            <h2>
              Tell MAT what to do
            </h2>

            <p>
              Describe the outcome
              you want. Chief
              Operations will choose
              the relevant
              specialists and return
              a coordinated result.
            </p>
          </div>

          <span
            className={
              styles.commandMode
            }
          >
            No external production
            actions
          </span>
        </div>

        <form
          action={
            submitMatAiCommand
          }
          className={
            styles.commandForm
          }
        >
          <label>
            <span>
              Task title
              <small>
                optional
              </small>
            </span>

            <input
              className={
                styles.input
              }
              name="title"
              placeholder="e.g. Review student retention risks"
            />
          </label>

          <label>
            <span>
              What would you like
              MAT to do?
            </span>

            <textarea
              className={
                styles.textarea
              }
              name="command"
              required
              placeholder="Example: Review the current tutoring operation. Identify the most important issues for today, ask the appropriate specialists to investigate, and give me a prioritised action plan."
            />
          </label>

          <div
            className={
              styles.commandFooter
            }
          >
            <p>
              The task and complete
              specialist audit trail
              remain recorded in the
              AI control plane.
            </p>

            <button
              className="admin-primary-button"
              type="submit"
            >
              Assign to AI Team
            </button>
          </div>
        </form>
      </section>

      <section
        className={
          styles.metrics
        }
        aria-label="AI Team status"
      >
        <div
          className={
            styles.metric
          }
        >
          <span>
            Working now
          </span>

          <strong>
            {
              activeTasks.length
            }
          </strong>

          <small>
            Active AI work
          </small>
        </div>

        <div
          className={`${styles.metric} ${
            approvals.length
              ? styles.metricAttention
              : ""
          }`}
        >
          <span>
            Needs decision
          </span>

          <strong>
            {
              approvals.length
            }
          </strong>

          <small>
            Human approvals
          </small>
        </div>

        <div
          className={
            styles.metric
          }
        >
          <span>
            Completed today
          </span>

          <strong>
            {
              completedToday.length
            }
          </strong>

          <small>
            Recorded tasks
          </small>
        </div>

        <div
          className={`${styles.metric} ${
            problemTasks.length
              ? styles.metricProblem
              : ""
          }`}
        >
          <span>
            Problems
          </span>

          <strong>
            {
              problemTasks.length
            }
          </strong>

          <small>
            Failed or blocked
          </small>
        </div>
      </section>

      <section
        className={`admin-panel ${styles.backlogPanel}`}
      >
        <div
          className={
            styles.sectionHead
          }
        >
          <div>
            <span
              className={
                styles.kicker
              }
            >
              Autonomous backlog
            </span>

            <h2>
              Company work
            </h2>

            <p>
              Persistent issues and
              improvements discovered
              by MAT. These remain
              here until they are
              resolved, cancelled or
              moved into monitoring.
            </p>
          </div>

          <span
            className={
              styles.countBadge
            }
          >
            {backlog.length}
          </span>
        </div>

        {backlog.length ? (
          <div
            className={
              styles.backlogList
            }
          >
            {backlog
              .slice(
                0,
                10,
              )
              .map(
                (item) => (
                  <article
                    className={
                      styles.backlogItem
                    }
                    key={
                      item.id
                    }
                  >
                    <div
                      className={
                        styles.backlogMain
                      }
                    >
                      <div
                        className={
                          styles.backlogTitleRow
                        }
                      >
                        <strong>
                          {
                            item.title
                          }
                        </strong>

                        <span
                          className={
                            styles.priorityScore
                          }
                        >
                          {
                            item.priority_score
                          }
                        </span>
                      </div>

                      <p>
                        {
                          item.description
                        }
                      </p>

                      <div
                        className={
                          styles.backlogMeta
                        }
                      >
                        <span>
                          {item.domain
                            .replaceAll(
                              "_",
                              " ",
                            )}
                        </span>

                        <span>
                          {item.priority}
                        </span>

                        <span>
                          {
                            item.risk_level
                          }{" "}
                          risk
                        </span>

                        <span>
                          discovered{" "}
                          {formatDate(
                            item.discovered_at,
                          )}
                        </span>
                      </div>
                    </div>

                    <div
                      className={
                        styles.backlogState
                      }
                    >
                      <span
                        className={
                          styles.pill
                        }
                      >
                        {statusLabel(
                          item.status,
                        )}
                      </span>

                      {item.assigned_agent ? (
                        <small>
                          {
                            item
                              .assigned_agent
                              .name
                          }
                        </small>
                      ) : (
                        <small>
                          Unassigned
                        </small>
                      )}

                      {item.approval_required ? (
                        <small
                          className={
                            styles.humanReview
                          }
                        >
                          Human review
                        </small>
                      ) : null}
                    </div>
                  </article>
                ),
              )}
          </div>
        ) : (
          <div
            className={
              styles.clearState
            }
          >
            <strong>
              Backlog is clear
            </strong>

            <span>
              The next daily Chief
              Operations review will
              add durable,
              evidence-backed work
              here when needed.
            </span>
          </div>
        )}
      </section>

      <div
        className={
          styles.ownerGrid
        }
      >
        <section
          className={`admin-panel ${styles.briefPanel}`}
        >
          <div
            className={
              styles.sectionHead
            }
          >
            <div>
              <span
                className={
                  styles.kicker
                }
              >
                Today&apos;s brief
              </span>

              <h2>
                Chief Operations
                review
              </h2>
            </div>

            {latestDaily ? (
              <span
                className={`${styles.pill} ${styles.complete}`}
              >
                completed
              </span>
            ) : null}
          </div>

          {latestDaily ? (
            <>
              <div
                className={
                  styles.briefSummary
                }
              >
                <span>
                  {formatDate(
                    latestDaily.completed_at ||
                      latestDaily.created_at,
                  )}
                </span>

                <strong>
                  {dailyOverall ||
                    "Daily operating review completed."}
                </strong>
              </div>

              {dailyActions.length ? (
                <div
                  className={
                    styles.actionList
                  }
                >
                  {dailyActions.map(
                    (
                      action,
                      index,
                    ) => (
                      <div
                        className={
                          styles.actionItem
                        }
                        key={`${index}-${action}`}
                      >
                        <span>
                          {index + 1}
                        </span>

                        <p>
                          {action}
                        </p>
                      </div>
                    ),
                  )}
                </div>
              ) : null}

              {dailyOutput ? (
                <details
                  className={
                    styles.reportDetails
                  }
                >
                  <summary>
                    View full daily
                    report
                  </summary>

                  <pre>
                    {dailyOutput}
                  </pre>
                </details>
              ) : null}
            </>
          ) : (
            <div
              className={
                styles.empty
              }
            >
              No scheduled daily
              operating review has
              been recorded yet.
            </div>
          )}
        </section>

        <section
          className={`admin-panel ${styles.workPanel}`}
        >
          <div
            className={
              styles.sectionHead
            }
          >
            <div>
              <span
                className={
                  styles.kicker
                }
              >
                Active work
              </span>

              <h2>
                Working now
              </h2>
            </div>

            <span
              className={
                styles.countBadge
              }
            >
              {
                activeTasks.length
              }
            </span>
          </div>

          {activeTasks.length ? (
            <div
              className={
                styles.compactTasks
              }
            >
              {activeTasks.map(
                (task) => (
                  <article
                    className={
                      styles.compactTask
                    }
                    key={
                      task.id
                    }
                  >
                    <strong>
                      {
                        task.title
                      }
                    </strong>

                    <span>
                      {statusLabel(
                        task.status,
                      )}
                      {" · "}
                      {formatDate(
                        task.started_at ||
                          task.created_at,
                      )}
                    </span>
                  </article>
                ),
              )}
            </div>
          ) : (
            <div
              className={
                styles.clearState
              }
            >
              <strong>
                No active work
              </strong>

              <span>
                The AI Team is not
                currently processing
                a task.
              </span>
            </div>
          )}
        </section>
      </div>

      {preparationApprovals.length ? (
        <section
          className={`admin-panel ${styles.decisionPanel}`}
        >
          <div
            className={
              styles.sectionHead
            }
          >
            <div>
              <span
                className={
                  styles.kicker
                }
              >
                Human control
              </span>

              <h2>
                Approval & preparation
              </h2>
            </div>
          </div>

          <div
            className={
              styles.queueList
            }
          >
            {preparationApprovals.map(
              (approval) => {
                const approvalTask =
                  tasksById.get(
                    approval.task_id,
                  );

                const supported =
                  isSupportedSessionReadPreparation(
                    approval,
                  );

                const canRun =
                  approval.status ===
                    "approved" &&
                  supported &&
                  approvalTask?.status ===
                    "waiting_approval";

                const completed =
                  approval.status ===
                    "approved" &&
                  supported &&
                  approvalTask?.status ===
                    "completed";

                return (
                  <article
                    className={
                      styles.decision
                    }
                    key={
                      approval.id
                    }
                  >
                    <div>
                      <strong>
                        {
                          approval.summary
                        }
                      </strong>

                      <span>
                        {
                          approval.action_key
                        }
                        {" · "}
                        {
                          approval.risk_level
                        }{" "}
                        risk
                      </span>
                    </div>

                    <span
                      className={
                        styles.pill
                      }
                    >
                      {
                        approval.status
                      }
                    </span>

                    {approval.status ===
                      "pending" ? (
                      <form
                        action={
                          decideMatAiPreparationApproval
                        }
                        className={
                          styles.approvalForm
                        }
                      >
                        <input
                          name="approvalId"
                          type="hidden"
                          value={
                            approval.id
                          }
                        />

                        <label
                          className={
                            styles.approvalNote
                          }
                        >
                          <span>
                            Decision note
                          </span>

                          <textarea
                            maxLength={
                              2000
                            }
                            name="decisionNote"
                            placeholder="Why are you approving or rejecting this internal preparation?"
                            required
                            rows={
                              3
                            }
                          />
                        </label>

                        <div
                          className={
                            styles.approvalActions
                          }
                        >
                          <button
                            className={
                              styles.approveButton
                            }
                            name="decision"
                            type="submit"
                            value="approved"
                          >
                            Approve
                          </button>

                          <button
                            className={
                              styles.rejectButton
                            }
                            name="decision"
                            type="submit"
                            value="rejected"
                          >
                            Reject
                          </button>
                        </div>

                        <p
                          className={
                            styles.approvalBoundary
                          }
                        >
                          Records the
                          human decision
                          only. Approval
                          does not run the
                          specialist.
                        </p>
                      </form>
                    ) : null}

                    {canRun ? (
                      <form
                        action={
                          runApprovedMatAiPreparation
                        }
                        className={
                          styles.executionForm
                        }
                      >
                        <input
                          name="approvalId"
                          type="hidden"
                          value={
                            approval.id
                          }
                        />

                        <div>
                          <strong>
                            Approved internal
                            preparation
                          </strong>

                          <p>
                            Class Operations may
                            now perform the
                            approved read-only
                            session investigation.
                            This is a separate
                            manual action.
                          </p>
                        </div>

                        <button
                          className={
                            styles.runPreparationButton
                          }
                          type="submit"
                        >
                          Run approved preparation
                        </button>

                        <p
                          className={
                            styles.approvalBoundary
                          }
                        >
                          Does not transition the
                          parent work item to
                          executing and does not
                          permit external or
                          business mutation.
                        </p>
                      </form>
                    ) : null}

                    {completed ? (
                      <div
                        className={
                          styles.preparationState
                        }
                      >
                        <strong>
                          Preparation completed
                        </strong>

                        <p>
                          The approved internal
                          investigation has an
                          audited completed queue
                          task. Parent work
                          execution remains
                          separate.
                        </p>
                      </div>
                    ) : null}

                    {approval.status ===
                      "approved" &&
                    !supported ? (
                      <div
                        className={
                          styles.preparationState
                        }
                      >
                        <strong>
                          Approved — runner not
                          enabled
                        </strong>

                        <p>
                          This capability has no
                          Phase 6F execution
                          primitive yet. It
                          remains non-executable.
                        </p>
                      </div>
                    ) : null}

                    {approval.status ===
                      "approved" &&
                    supported &&
                    !canRun &&
                    !completed ? (
                      <div
                        className={
                          styles.preparationState
                        }
                      >
                        <strong>
                          Approved — not runnable
                        </strong>

                        <p>
                          The linked preparation
                          task is not in the
                          waiting state required
                          by the Phase 6F runner.
                        </p>
                      </div>
                    ) : null}

                    {approval.status ===
                      "rejected" ? (
                      <div
                        className={
                          styles.preparationState
                        }
                      >
                        <strong>
                          Preparation rejected
                        </strong>

                        <p>
                          No specialist
                          preparation is
                          authorised for this
                          decision.
                        </p>
                      </div>
                    ) : null}

                    {approval.status !==
                      "pending" ? (
                      <div
                        className={
                          styles.decisionHistory
                        }
                      >
                        <span>
                          Decision
                        </span>

                        <strong>
                          {
                            approval.status
                          }
                        </strong>

                        {approval.decided_by_email ? (
                          <small>
                            {
                              approval.decided_by_email
                            }
                          </small>
                        ) : null}

                        {approval.decided_at ? (
                          <small>
                            {
                              formatDate(
                                approval.decided_at,
                              )
                            }
                          </small>
                        ) : null}

                        {approval.decision_note ? (
                          <p>
                            {
                              approval.decision_note
                            }
                          </p>
                        ) : null}
                      </div>
                    ) : null}
                  </article>
                );
              },
            )}
          </div>
        </section>
      ) : null}

      <section
        className={`admin-panel ${styles.completedPanel}`}
      >
        <div
          className={
            styles.sectionHead
          }
        >
          <div>
            <span
              className={
                styles.kicker
              }
            >
              Recent work
            </span>

            <h2>
              Recently completed
            </h2>

            <p>
              Validation and
              development test tasks
              are hidden from this
              everyday view.
            </p>
          </div>
        </div>

        {recentCompleted.length ? (
          <div
            className={
              styles.completedList
            }
          >
            {recentCompleted.map(
              (task) => {
                const specialists =
                  specialistsFor(
                    task,
                  );

                const output =
                  outputFor(
                    task,
                  );

                return (
                  <article
                    className={
                      styles.completedTask
                    }
                    key={
                      task.id
                    }
                  >
                    <div
                      className={
                        styles.completedHead
                      }
                    >
                      <div>
                        <strong>
                          {
                            task.title
                          }
                        </strong>

                        <span>
                          {
                            task.task_type
                          }
                          {" · "}
                          {formatDate(
                            task.completed_at ||
                              task.created_at,
                          )}
                        </span>
                      </div>

                      <span
                        className={`${styles.pill} ${styles.complete}`}
                      >
                        completed
                      </span>
                    </div>

                    {specialists.length ? (
                      <div
                        className={
                          styles.specialists
                        }
                      >
                        {specialists.map(
                          (
                            specialist,
                          ) => (
                            <span
                              className={
                                styles.pill
                              }
                              key={
                                specialist
                              }
                            >
                              {
                                specialist
                              }
                            </span>
                          ),
                        )}
                      </div>
                    ) : null}

                    {task.error ? (
                      <p
                        className={
                          styles.taskError
                        }
                      >
                        {
                          task.error
                        }
                      </p>
                    ) : null}

                    {output ? (
                      <details
                        className={
                          styles.taskDetails
                        }
                      >
                        <summary>
                          View result
                        </summary>

                        <pre>
                          {output}
                        </pre>
                      </details>
                    ) : (
                      <span
                        className={
                          styles.noOutput
                        }
                      >
                        No final output
                        recorded.
                      </span>
                    )}
                  </article>
                );
              },
            )}
          </div>
        ) : (
          <div
            className={
              styles.empty
            }
          >
            No completed operational
            tasks to show yet.
          </div>
        )}
      </section>

      <details
        className={
          styles.advanced
        }
      >
        <summary>
          <div>
            <span
              className={
                styles.kicker
              }
            >
              Advanced
            </span>

            <strong>
              Team, automation and
              control-plane details
            </strong>
          </div>

          <span>
            {activeAgents} agents ·{" "}
            {
              taskCountResponse.count ||
              0
            }{" "}
            tasks ·{" "}
            {
              runCountResponse.count ||
              0
            }{" "}
            runs
          </span>
        </summary>

        <div
          className={
            styles.advancedBody
          }
        >
          <section
            className="admin-panel"
          >
            <div
              className={
                styles.sectionHead
              }
            >
              <div>
                <span
                  className={
                    styles.kicker
                  }
                >
                  Workforce
                </span>

                <h2>
                  AI team
                </h2>
              </div>
            </div>

            {manager ? (
              <article
                className={
                  styles.managerCard
                }
              >
                <div>
                  <span>
                    Manager
                  </span>

                  <strong>
                    {
                      manager.name
                    }
                  </strong>

                  <small>
                    {
                      manager.department
                    }
                  </small>
                </div>

                <span
                  className={`${styles.pill} ${styles.active}`}
                >
                  {
                    manager.status
                  }
                </span>
              </article>
            ) : null}

            <div
              className={
                styles.agents
              }
            >
              {specialists.map(
                (agent) => (
                  <article
                    className={
                      styles.agent
                    }
                    key={
                      agent.id
                    }
                  >
                    <strong>
                      {
                        agent.name
                      }
                    </strong>

                    <span>
                      {
                        agent.department
                      }
                    </span>

                    <small>
                      {
                        agent.risk_ceiling
                      }{" "}
                      risk ceiling
                    </small>
                  </article>
                ),
              )}
            </div>
          </section>

          <section
            className="admin-panel"
          >
            <div
              className={
                styles.sectionHead
              }
            >
              <div>
                <span
                  className={
                    styles.kicker
                  }
                >
                  Automation
                </span>

                <h2>
                  Scheduled work
                </h2>
              </div>
            </div>

            {schedules.length ? (
              <div
                className={
                  styles.queueList
                }
              >
                {schedules.map(
                  (schedule) => (
                    <article
                      className={
                        styles.queueItem
                      }
                      key={
                        schedule.id
                      }
                    >
                      <strong>
                        {
                          schedule.name
                        }
                      </strong>

                      <span>
                        {schedule.description ||
                          "Autonomous MAT operation"}
                      </span>

                      <small>
                        Next:{" "}
                        {formatDate(
                          schedule.next_run_at,
                        )}
                        {" · "}
                        {
                          schedule.timezone
                        }
                      </small>
                    </article>
                  ),
                )}
              </div>
            ) : (
              <div
                className={
                  styles.empty
                }
              >
                No autonomous
                schedules are
                enabled.
              </div>
            )}
          </section>

          <section
            className="admin-panel"
          >
            <div
              className={
                styles.sectionHead
              }
            >
              <div>
                <span
                  className={
                    styles.kicker
                  }
                >
                  Governance
                </span>

                <h2>
                  Current safety
                  boundary
                </h2>
              </div>
            </div>

            <div
              className={
                styles.safety
              }
            >
              {[
                "Manual AI Team commands currently run in advisory mode.",
                "Production write tools remain disabled for normal commands.",
                "High-risk permissions remain human approval-gated.",
                "Every managed task is recorded in the control plane.",
                "Specialist delegation and agent runs remain auditable.",
                "Browser roles cannot access AI control-plane tables.",
              ].map(
                (item) => (
                  <div
                    className={
                      styles.safetyRow
                    }
                    key={
                      item
                    }
                  >
                    <span
                      className={
                        styles.check
                      }
                    >
                      ✓
                    </span>

                    <span>
                      {item}
                    </span>
                  </div>
                ),
              )}
            </div>
          </section>

          <section
            className="admin-panel"
          >
            <div
              className={
                styles.sectionHead
              }
            >
              <div>
                <span
                  className={
                    styles.kicker
                  }
                >
                  Audit
                </span>

                <h2>
                  Raw task history
                </h2>

                <p>
                  Includes validation,
                  testing and control
                  plane work hidden
                  from the everyday
                  view.
                </p>
              </div>
            </div>

            <div
              className={
                styles.auditList
              }
            >
              {tasks.map(
                (task) => (
                  <details
                    className={
                      styles.auditTask
                    }
                    key={
                      task.id
                    }
                  >
                    <summary>
                      <div>
                        <strong>
                          {
                            task.title
                          }
                        </strong>

                        <span>
                          {
                            task.task_type
                          }
                          {" · "}
                          {formatDate(
                            task.created_at,
                          )}
                        </span>
                      </div>

                      <span
                        className={
                          styles.pill
                        }
                      >
                        {statusLabel(
                          task.status,
                        )}
                      </span>
                    </summary>

                    <div
                      className={
                        styles.auditBody
                      }
                    >
                      {task.error ? (
                        <p
                          className={
                            styles.taskError
                          }
                        >
                          {
                            task.error
                          }
                        </p>
                      ) : (
                        <pre>
                          {outputFor(
                            task,
                          ) ||
                            "No final output recorded."}
                        </pre>
                      )}
                    </div>
                  </details>
                ),
              )}
            </div>
          </section>
        </div>
      </details>
    </div>
  );
}
