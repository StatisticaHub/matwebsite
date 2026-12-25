"use client";

import { useEffect, useRef } from "react";

type RecoveryArea = "page" | "student" | "tutor" | "admin";
const titles: Record<RecoveryArea, string> = {
  page: "This page could not be loaded",
  student: "Your learning workspace could not be loaded",
  tutor: "Your teaching workspace could not be loaded",
  admin: "This management page could not be loaded",
};

export default function MatRecoveryPanel({ area = "page" }: { area?: RecoveryArea }) {
  const heading = useRef<HTMLHeadingElement>(null);
  useEffect(() => { heading.current?.focus(); }, []);

  return (
    <section aria-labelledby="mat-recovery-heading" style={{ maxWidth: "42rem", margin: "2rem auto", padding: "1.5rem", lineHeight: 1.6, overflowWrap: "anywhere" }}>
      <h2 id="mat-recovery-heading" ref={heading} tabIndex={-1}>{titles[area]}</h2>
      <p>There was a temporary problem or an unexpected error. Please reload the page to check its current state.</p>
      <p>If you were saving a record, submitting a request or recording a payment, check whether it was saved before submitting again. Unsaved edits may be lost.</p>
      <button type="button" onClick={() => window.location.reload()} style={{ padding: "0.7rem 1rem", minHeight: "44px", cursor: "pointer" }}>Reload page</button>
      <p>If the problem continues, contact My Academic Tutor support without sharing passwords, access links or payment details.</p>
    </section>
  );
}
