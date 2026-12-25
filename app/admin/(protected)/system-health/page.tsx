import { operationDateTime } from "@/lib/admin-operations-overview";
import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import Link from "next/link";
import { loadSystemHealthReport, type HealthGroup, type HealthStatus } from "@/lib/system-health";

export const metadata = { title: "System Health" };
export const dynamic = "force-dynamic";

const groupOrder: HealthGroup[] = ["Infrastructure", "Automation", "CRM & delivery", "Finance integrity", "Growth & analytics"];
const statusLabels: Record<HealthStatus, string> = {
  healthy: "Healthy",
  attention: "Needs attention",
  failed: "Failed",
};

function dateTime(value: string) { return operationDateTime(value); }

export default async function SystemHealthPage() {
  if (!await getAdminSession()) redirect("/admin/login");
  const report = await loadSystemHealthReport();

  const actionChecks = report.checks
    .filter((check) => check.group !== "Growth & analytics" && check.status !== "healthy")
    .sort((a, b) => {
      const weight: Record<HealthStatus, number> = {
        failed: 0,
        attention: 1,
        healthy: 2,
      };

      return weight[a.status] - weight[b.status];
    });

  return (
    <div className="admin-page system-health-page">
      <header className="admin-page-head system-health-head">
        <div>

          <h1>System health</h1>
          <p>Review essential configuration, teaching operations and financial records. Optional website-growth checks are listed separately.</p>
        </div>
        <Link className="admin-primary-button" href="/admin/system-health">Refresh checks</Link>
      </header>

      <section className={`system-health-overall ${report.overall}`}>
        <div>
          <span className="system-health-dot" aria-hidden="true" />
          <div>
            <span>Core operational status</span>
            <strong>{statusLabels[report.overall]}</strong>
          </div>
        </div>
        <p>{report.totals.healthy} healthy · {report.totals.attention} need attention · {report.totals.failed} failed</p>
        <small>Checked {dateTime(report.checkedAt)}</small>
      </section>

      <section className="system-health-summary-grid">
        <article className="healthy"><span>Healthy</span><strong>{report.totals.healthy}</strong><small>Core checks currently clear</small></article>
        <article className="attention"><span>Needs attention</span><strong>{report.totals.attention}</strong><small>Operational review recommended</small></article>
        <article className="failed"><span>Failed</span><strong>{report.totals.failed}</strong><small>Configuration or delivery failure</small></article>
      </section>

      {actionChecks.length > 0 ? (
        <section className="admin-panel system-health-group">
          <div className="admin-card-header">
            <div>
              <span className="admin-eyebrow">Core checks</span>
              <h2>What needs attention</h2>
            </div>
            <span className="admin-status">
              {actionChecks.length} priority item{actionChecks.length === 1 ? "" : "s"}
            </span>
          </div>

          <div className="system-health-check-list">
            {actionChecks.map((check) => (
              <article
                className={`system-health-check ${check.status}`}
                key={`priority-${check.id}`}
              >
                <div className="system-health-check-status">
                  <span className="system-health-dot" aria-hidden="true" />
                  <strong>{statusLabels[check.status]}</strong>
                </div>

                <div className="system-health-check-copy">
                  <div className="system-health-check-title">
                    <h3>{check.title}</h3>
                    {typeof check.count === "number" ? (
                      <span className="system-health-count">
                        {check.count}
                      </span>
                    ) : null}
                  </div>

                  <p>{check.summary}</p>

                  {check.detail ? (
                    <small>{check.detail}</small>
                  ) : null}
                </div>

                {check.href ? (
                  <Link
                    className="admin-secondary-button system-health-link"
                    href={check.href}
                  >
                    {check.hrefLabel || "Review"}
                  </Link>
                ) : null}
              </article>
            ))}
          </div>
        </section>
      ) : (
        <section className="admin-panel system-health-principle">
          <div>
            <span className="admin-eyebrow">Operations</span>
            <h2>No action required</h2>
          </div>
          <p>
            No issues were detected by the core checks. This does not verify every integration or workflow.
          </p>
        </section>
      )}

      <section className="admin-panel system-health-principle">
        <div><span className="admin-eyebrow">How to read this</span><h2>Understanding the checks</h2></div>
        <p><strong>Failed</strong> means a technical dependency, query or outbound delivery has failed. <strong>Needs attention</strong> means the system is working but an operational record needs human review. Normal queues are not treated as outages. Configuration checks confirm presence only, and row-based checks are limited to the records returned by the database.</p>
      </section>

      {groupOrder.map((group) => {
        const checks = report.checks.filter((check) => check.group === group);
        if (!checks.length) return null;
        return (
          <details className="admin-panel system-health-group" key={group}>
            <summary className="mat-health-summary">
              <strong>{group === "Growth & analytics" ? "Optional website growth checks" : group}</strong>
              <span>{checks.length} checks</span>
            </summary>
            <div className="system-health-check-list">
              {checks.map((check) => (
                <article className={`system-health-check ${check.status}`} key={check.id}>
                  <div className="system-health-check-status">
                    <span className="system-health-dot" aria-hidden="true" />
                    <strong>{statusLabels[check.status]}</strong>
                  </div>
                  <div className="system-health-check-copy">
                    <div className="system-health-check-title">
                      <h3>{check.title}</h3>
                      {typeof check.count === "number" ? <span className="system-health-count">{check.count}</span> : null}
                    </div>
                    <p>{check.summary}</p>
                    {check.detail ? <small>{check.detail}</small> : null}
                  </div>
                  {check.href ? <Link className="admin-secondary-button system-health-link" href={check.href}>{check.hrefLabel || "Review"}</Link> : null}
                </article>
              ))}
            </div>
          </details>
        );
      })}

      <section className="admin-panel system-health-principle">
        <div><h2>Optional and paused tools</h2></div>
        <p>AI execution, automated enquiry emails and mandatory monthly reporting are disabled in this release. GA4 configuration and historical analytics delivery are not core health checks. Existing records remain accessible in Settings.</p>
      </section>
    </div>
  );
}
