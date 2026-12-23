"use client";

import { useRef, useState } from "react";
import { useRouter } from "next/navigation";

type Props = {
  endpoint: string;
};

export default function MatLessonCompleteButton({
  endpoint,
}: Props) {
  const router = useRouter();
  const busy = useRef(false);

  const [saving, setSaving] = useState(false);
  const [completed, setCompleted] = useState(false);
  const [error, setError] = useState("");

  async function markComplete() {
    if (busy.current || completed) return;

    busy.current = true;
    setSaving(true);
    setError("");

    try {
      const url = new URL(endpoint, window.location.origin);

      if (url.origin !== window.location.origin) {
        throw new Error("Invalid completion endpoint.");
      }

      const response = await fetch(url, {
        method: "POST",
        mode: "same-origin",
        credentials: "same-origin",
        referrerPolicy: "origin",
        redirect: "error",
        cache: "no-store",
        headers: {
          Accept: "application/json",
        },
      });

      const result = await response.json().catch(() => null);

      if (!response.ok || result?.success !== true) {
        throw new Error(
          typeof result?.error === "string"
            ? result.error
            : "Unable to save progress. Please try again."
        );
      }

      setCompleted(true);
      router.refresh();

    } catch (err) {
      setError(
        err instanceof Error
          ? err.message
          : "Unable to save progress. Please try again."
      );
    } finally {
      busy.current = false;
      setSaving(false);
    }
  }

  return (
    <div
      style={{
        display: "grid",
        gap: "8px",
        justifyItems: "center",
      }}
      aria-busy={saving}
    >
      <button
        type="button"
        onClick={markComplete}
        disabled={saving || completed}
        style={{
          opacity: saving ? 0.65 : 1,
          cursor: saving ? "wait" : undefined,
        }}
      >
        {saving
          ? "Saving progress…"
          : completed
            ? "✓ Completed"
            : "Mark complete"}
      </button>

      <span
        role="status"
        aria-live="polite"
        style={{ fontSize: "0.85rem", color: "#157061" }}
      >
        {completed ? "Your progress has been saved." : ""}
      </span>

      {error && (
        <p
          role="alert"
          style={{
            color: "#b42318",
            fontSize: "0.85rem",
            margin: 0,
            maxWidth: "32ch",
          }}
        >
          {error}
        </p>
      )}
    </div>
  );
}
