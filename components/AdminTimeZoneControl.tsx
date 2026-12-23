
"use client";

import {
  useState,
} from "react";

import {
  useRouter,
} from "next/navigation";

import TimeZoneSelect from "@/components/TimeZoneSelect";

type Props = {
  initialTimeZone: string;
};

export default function AdminTimeZoneControl({
  initialTimeZone,
}: Props) {
  const router =
    useRouter();

  const [
    timeZone,
    setTimeZone,
  ] =
    useState(
      initialTimeZone,
    );

  const [
    state,
    setState,
  ] =
    useState<
      | "idle"
      | "saving"
      | "error"
    >("idle");

  const [savedTimeZone, setSavedTimeZone] = useState(initialTimeZone);

  async function change(
    nextTimeZone: string,
  ) {
    if (state === "saving") return;
    setTimeZone(nextTimeZone);

    setState(
      "saving",
    );

    try {
      const response =
        await fetch(
          "/api/admin/timezone",
          {
            method:
              "POST",

            headers: {
              "Content-Type":
                "application/json",
            },

            body:
              JSON.stringify({
                timezone:
                  nextTimeZone,
              }),
          },
        );

      if (
        !response.ok
      ) {
        throw new Error();
      }

      setSavedTimeZone(nextTimeZone);
      setState("idle");

      router.refresh();
    } catch {
      setTimeZone(savedTimeZone);
      setState(
        "error",
      );
    }
  }

  return (
    <div className="admin-timezone-control">
      <label htmlFor="mat-admin-timezone">Session timezone</label>

      <TimeZoneSelect
        id="mat-admin-timezone"
        value={timeZone}
        onChange={change}
        disabled={
          state ===
          "saving"
        }
      />

      <small role="status" aria-live="polite">
        {state ===
        "saving"
          ? "Saving…"
          : state ===
              "error"
            ? "Could not confirm the change. Last saved selection restored."
            : "Saved for this browser."}
      </small>
    </div>
  );
}
