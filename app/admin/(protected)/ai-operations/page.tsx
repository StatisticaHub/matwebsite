import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  submitMatAiCommand,
} from "@/app/admin/ai-operations-actions";

import styles from "./ai-operations.module.css";

export const metadata = {
  title:
    "AI Operations · MAT Admin",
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

type ScheduleRow = {
  id: string;
  name: string;
  description: string | null;
  timezone: string;
  active: boolean;
  next_run_at: string | null;
};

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
      .limit(12),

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
    schedulesResponse.error ||
    taskCountResponse.error ||
    runCountResponse.error;

  if (firstError) {
    throw new Error(
      `Could not load MAT AI Operations: ${firstError.message}`,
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

  const schedules =
    (schedulesResponse.data ||
      []) as ScheduleRow[];

  const activeAgents =
    agents.filter(
      (agent) =>
        agent.status ===
        "active",
    ).length;

  const recentRunning =
    tasks.filter(
      (task) =>
        task.status ===
          "in_progress" ||
        task.status ===
          "planning" ||
        task.status ===
          "assigned",
    ).length;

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
            MAT AI workforce
          </span>

          <h1>
            AI operations
          </h1>

          <p>
            Command centre for
            MAT Chief Operations
            and the specialist AI
            team. Review work,
            delegation, approvals
            and scheduled operations
            from one place.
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

          Advisory mode
        </div>
      </header>

      {params.submitted ? (
        <div
          className={`${styles.notice} ${styles.success}`}
        >
          MAT Chief Operations
          completed task{" "}
          {params.submitted}.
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
        className={
          styles.metrics
        }
      >
        <article
          className={
            styles.metric
          }
        >
          <span>
            Active agents
          </span>

          <strong>
            {activeAgents}
          </strong>

          <small>
            {agents.length} registered
          </small>
        </article>

        <article
          className={
            styles.metric
          }
        >
          <span>
            Total tasks
          </span>

          <strong>
            {taskCountResponse.count ||
              0}
          </strong>

          <small>
            {recentRunning} active in
            recent queue
          </small>
        </article>

        <article
          className={
            styles.metric
          }
        >
          <span>
            Agent runs
          </span>

          <strong>
            {runCountResponse.count ||
              0}
          </strong>

          <small>
            Manager + specialists
          </small>
        </article>

        <article
          className={
            styles.metric
          }
        >
          <span>
            Approvals
          </span>

          <strong>
            {approvals.length}
          </strong>

          <small>
            Pending human decisions
          </small>
        </article>

        <article
          className={
            styles.metric
          }
        >
          <span>
            Schedules
          </span>

          <strong>
            {schedules.length}
          </strong>

          <small>
            Active autonomous jobs
          </small>
        </article>
      </section>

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
              Give the AI team a task
            </h2>
          </div>

          <span
            className={
              styles.pill
            }
          >
            No production write tools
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
            Task title
            <input
              className={
                styles.input
              }
              name="title"
              type="text"
              maxLength={180}
              placeholder="Optional — generated from the command if blank"
            />
          </label>

          <label>
            Command
            <textarea
              className={
                styles.textarea
              }
              name="command"
              maxLength={20_000}
              required
              placeholder="Example: Review the current MAT course publishing workflow. Ask Engineering, Database and Academic QA to identify risks, then give me a prioritised improvement plan."
            />
          </label>

          <div
            className={
              styles.commandFooter
            }
          >
            <p>
              Chief Operations can
              delegate to any
              specialist, compare
              their findings and
              persist the complete
              audit trail. It cannot
              currently deploy,
              publish, send, schedule
              or make financial
              changes.
            </p>

            <button
              className="admin-primary-button"
              type="submit"
            >
              Run AI team
            </button>
          </div>
        </form>
      </section>

      <div
        className={
          styles.layout
        }
      >
        <div
          className={
            styles.panel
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
                  Operations log
                </span>

                <h2>
                  Recent tasks
                </h2>

                <p>
                  Latest manager and
                  specialist work
                  recorded in the
                  control plane.
                </p>
              </div>
            </div>

            <div
              className={
                styles.tasks
              }
            >
              {tasks.length ? (
                tasks.map(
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
                          styles.task
                        }
                        key={
                          task.id
                        }
                      >
                        <div
                          className={
                            styles.taskHead
                          }
                        >
                          <div>
                            <h3
                              className={
                                styles.taskTitle
                              }
                            >
                              {
                                task.title
                              }
                            </h3>

                            <p
                              className={
                                styles.taskSub
                              }
                            >
                              {
                                task.task_type
                              }{" "}
                              ·{" "}
                              {
                                task.risk_level
                              }{" "}
                              risk ·{" "}
                              {formatDate(
                                task.created_at,
                              )}
                            </p>
                          </div>

                          <span
                            className={`${styles.pill} ${styles.taskStatus}`}
                          >
                            {
                              task.status
                            }
                          </span>
                        </div>

                        <div
                          className={
                            styles.taskBody
                          }
                        >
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
                          ) : output ? (
                            <p
                              className={
                                styles.output
                              }
                            >
                              {output.length >
                              4000
                                ? `${output.slice(
                                    0,
                                    4000,
                                  )}\n\n[output truncated in dashboard]`
                                : output}
                            </p>
                          ) : (
                            <p
                              className={
                                styles.output
                              }
                            >
                              No final
                              output
                              recorded yet.
                            </p>
                          )}
                        </div>
                      </article>
                    );
                  },
                )
              ) : (
                <div
                  className={
                    styles.empty
                  }
                >
                  No AI tasks have
                  been recorded yet.
                </div>
              )}
            </div>
          </section>
        </div>

        <aside
          className={
            styles.sideStack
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

            <div
              className={
                styles.agents
              }
            >
              {agents.map(
                (agent) => (
                  <article
                    className={
                      styles.agent
                    }
                    key={
                      agent.id
                    }
                  >
                    <div
                      className={
                        styles.agentTop
                      }
                    >
                      <div>
                        <p
                          className={
                            styles.agentName
                          }
                        >
                          {
                            agent.name
                          }
                        </p>

                        <p
                          className={
                            styles.agentDepartment
                          }
                        >
                          {
                            agent.department
                          }
                        </p>
                      </div>
                    </div>

                    <div
                      className={
                        styles.agentMeta
                      }
                    >
                      <span
                        className={`${styles.pill} ${agent.status === "active" ? styles.active : ""}`}
                      >
                        {
                          agent.status
                        }
                      </span>

                      <span
                        className={
                          styles.pill
                        }
                      >
                        {
                          agent.risk_ceiling
                        }{" "}
                        ceiling
                      </span>

                      {agent.is_manager ? (
                        <span
                          className={`${styles.pill} ${styles.manager}`}
                        >
                          manager
                        </span>
                      ) : null}
                    </div>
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
                  Human control
                </span>

                <h2>
                  Pending approvals
                </h2>
              </div>
            </div>

            <div
              className={
                styles.queueList
              }
            >
              {approvals.length ? (
                approvals.map(
                  (approval) => (
                    <div
                      className={
                        styles.queueItem
                      }
                      key={
                        approval.id
                      }
                    >
                      <strong>
                        {
                          approval.summary
                        }
                      </strong>

                      <span>
                        {
                          approval.action_key
                        }{" "}
                        ·{" "}
                        {
                          approval.risk_level
                        }{" "}
                        risk
                      </span>
                    </div>
                  ),
                )
              ) : (
                <div
                  className={
                    styles.empty
                  }
                >
                  No approvals
                  pending.
                </div>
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
                  Autonomous work
                </span>

                <h2>
                  Schedules
                </h2>
              </div>
            </div>

            <div
              className={
                styles.queueList
              }
            >
              {schedules.length ? (
                schedules.map(
                  (schedule) => (
                    <div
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
                        Next:{" "}
                        {formatDate(
                          schedule.next_run_at,
                        )}{" "}
                        ·{" "}
                        {
                          schedule.timezone
                        }
                      </span>
                    </div>
                  ),
                )
              ) : (
                <div
                  className={
                    styles.empty
                  }
                >
                  No autonomous
                  schedules enabled
                  yet.
                </div>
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
                  Safety boundary
                </span>

                <h2>
                  Phase 1 controls
                </h2>
              </div>
            </div>

            <div
              className={
                styles.safety
              }
            >
              {[
                "Production write tools are disabled.",
                "High-risk permissions remain approval-gated.",
                "Every managed task is recorded in the control plane.",
                "Specialist delegation is auditable.",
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
        </aside>
      </div>
    </div>
  );
}
