"use client";

import { useId, useState, type ReactNode } from "react";
import "./mat-workspace-refinement.css";

// Navigation remains visible on desktop. On mobile it is a compact disclosure,
// not a modal, so the normal document order and keyboard navigation are retained.
export default function MatWorkspaceNav({ children, className, label }: {
  children: ReactNode; className: string; label: string;
}) {
  const id = useId();
  const [open, setOpen] = useState(false);
  return <>
    <button className="mat-workspace-menu-toggle" type="button" aria-controls={id} aria-expanded={open} onClick={() => setOpen(v => !v)}>
      {open ? "Close menu" : "Workspace menu"}<span aria-hidden="true">{open ? "−" : "+"}</span>
    </button>
    <nav id={id} className={`${className} mat-workspace-menu${open ? " is-expanded" : ""}`} aria-label={label}
      onClick={event => { if (event.target instanceof Element && event.target.closest("a[href]")) setOpen(false); }}>
      {children}
    </nav>
  </>;
}

export function MatLessonOutline({ children }: { children: ReactNode }) {
  const id = useId();
  const [open, setOpen] = useState(false);
  return <aside className="mat-lms-outline" aria-label="Course outline">
    <button type="button" className="mat-lesson-outline-toggle" aria-expanded={open} aria-controls={id} onClick={() => setOpen(v => !v)}>
      {open ? "Hide course outline" : "Show course outline"}<span aria-hidden="true">{open ? "−" : "+"}</span>
    </button>
    <div id={id} className={`mat-lesson-outline-content${open ? " is-expanded" : ""}`}>{children}</div>
  </aside>;
}
