"use client";

import Link from "next/link";
import { useState } from "react";

type StudentRow = { id: string; name: string; email: string; status: string; portal_enabled: boolean; auth_user_id: string | null };
type LinkRow = { id: string; student_id: string; token_preview: string; expires_at: string | null; created_at: string; last_accessed_at: string | null };

export default function PortalAccessManager({ students, links, focusStudentId }: { students: StudentRow[]; links: LinkRow[]; focusStudentId?: string }) {
  const [remaining, setRemaining] = useState(links);
  const [busy, setBusy] = useState<string | null>(null);
  const [message, setMessage] = useState<string | null>(null);
  async function revokeLink(linkId: string) {
    setBusy(linkId);
    setMessage(null);
    try {
      const response = await fetch("/api/admin/student-portals", {
        method: "DELETE", headers: { "Content-Type": "application/json" }, body: JSON.stringify({ linkId }),
      });
      if (!response.ok) throw new Error("Could not revoke legacy link.");
      setRemaining(current => current.filter(link => link.id !== linkId));
      setMessage("Legacy link revoked.");
    } catch (error) {
      setMessage(error instanceof Error ? error.message : "Could not revoke legacy link.");
    } finally { setBusy(null); }
  }
  const ordered = [...students].sort((a, b) => Number(b.id === focusStudentId) - Number(a.id === focusStudentId) || a.name.localeCompare(b.name));
  return (
    <div className="admin-portal-manager">
      {message && <div role="status" className="admin-portal-message">{message}</div>}
      {ordered.map(student => (
        <article key={student.id} className={student.id === focusStudentId ? "is-focus" : ""}>
          <div className="admin-portal-student"><strong>{student.name}</strong><span>{student.email}</span></div>
          <div className="admin-portal-state"><strong>{student.status === "active" && student.portal_enabled && student.auth_user_id ? "Account enabled" : "Account not enabled"}</strong></div>
          <div className="admin-portal-actions"><Link className="admin-secondary-button" href={`/admin/student-access?student=${encodeURIComponent(student.id)}`}>Manage student login →</Link></div>
          {remaining.filter(link => link.student_id === student.id).map(link => (
            <div key={link.id} className="admin-portal-actions"><span>Retired legacy link</span><button type="button" disabled={busy !== null} className="admin-secondary-button" onClick={() => revokeLink(link.id)}>Revoke stored link</button></div>
          ))}
        </article>
      ))}
      {!students.length && <div className="admin-empty">No student records yet.</div>}
    </div>
  );
}
