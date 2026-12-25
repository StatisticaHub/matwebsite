"use client";

import { useId, useRef, useState, type ReactNode, type KeyboardEvent } from "react";
import "./mat-workspace-refinement.css";

// Navigation remains visible on desktop. On mobile it is a compact disclosure,
// not a modal, so the normal document order and keyboard navigation are retained.
export default function MatWorkspaceNav({ children, className, label, studentDisclosure = false }: {
  children: ReactNode; className: string; label: string; studentDisclosure?: boolean;
}) {
  const id = useId();
  const [open, setOpen] = useState(false);
  const toggle = useRef<HTMLButtonElement>(null);
  function dismiss(event: KeyboardEvent<HTMLElement>) {
    if (studentDisclosure && open && event.key === "Escape" && toggle.current?.getClientRects().length) {
      event.preventDefault();
      event.stopPropagation();
      setOpen(false);
      toggle.current?.focus();
    }
  }
  return <>
    <button ref={toggle} onKeyDown={dismiss} className={`mat-workspace-menu-toggle${studentDisclosure ? " mat-a059-menu-toggle" : ""}`} type="button" aria-controls={id} aria-expanded={open} onClick={() => setOpen(v => !v)}>
      {open ? "Close menu" : "Workspace menu"}<span aria-hidden="true">{open ? "−" : "+"}</span>
    </button>
    <nav id={id} className={`${className} mat-workspace-menu${open ? " is-expanded" : ""}`} aria-label={label}
      onKeyDown={dismiss}
      // Capture before Next Link handles the click and prevents its native default.
      onClickCapture={event => {
        if (!(event.target instanceof Element) || !event.target.closest("a[href]")) return;
        if (studentDisclosure && (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey || event.defaultPrevented || event.button !== 0)) return;
        if (studentDisclosure && open && toggle.current?.getClientRects().length) toggle.current?.focus();
        setOpen(false);
      }}>
      {children}
    </nav>
  </>;
}

export function MatLessonOutline({ children }: { children: ReactNode }) {
  const id = useId();
  const [open, setOpen] = useState(false);
  const toggle = useRef<HTMLButtonElement>(null);
  return <aside className="mat-lms-outline" aria-label="Course outline" onKeyDown={event => {
    if (open && event.key === "Escape" && !event.defaultPrevented && toggle.current?.getClientRects().length) {
      event.preventDefault();
      event.stopPropagation();
      setOpen(false);
      toggle.current.focus();
    }
  }}>
    <button ref={toggle} type="button" className="mat-lesson-outline-toggle" aria-expanded={open} aria-controls={id} onClick={() => setOpen(v => !v)}>
      {open ? "Hide course outline" : "Show course outline"}<span aria-hidden="true">{open ? "−" : "+"}</span>
    </button>
    <div id={id} className={`mat-lesson-outline-content${open ? " is-expanded" : ""}`}>{children}</div>
  </aside>;
}
