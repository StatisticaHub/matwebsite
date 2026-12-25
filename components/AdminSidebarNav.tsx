"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { useEffect, useRef, useState } from "react";
import { additionalAdminTools, academicResourceTools, otherAdminTools } from "@/lib/admin-tool-links";

type Props = { openSessionRequests: number | null; openGeneralSupport: number | null };
type Item = { href: string; label: string; badge?: number | null };
type Section = { main: Item; links: Item[] };

function matches(path: string, href: string) {
  return path === href || (href !== "/admin" && path.startsWith(`${href}/`));
}

export default function AdminSidebarNav({ openSessionRequests, openGeneralSupport }: Props) {
  const pathname = usePathname();
  const [open, setOpen] = useState(false);
  const toggleRef = useRef<HTMLButtonElement>(null);
  useEffect(() => {
    if (!open) return;
    const onKeyDown = (event: KeyboardEvent) => {
      if (event.key === "Escape" && !event.defaultPrevented &&
          event.target instanceof Element &&
          (event.target.closest("#admin-navigation") || toggleRef.current?.contains(event.target))) {
        event.preventDefault();
        setOpen(false);
        if (toggleRef.current?.getClientRects().length) toggleRef.current.focus();
      }
    };
    document.addEventListener("keydown", onKeyDown);
    return () => document.removeEventListener("keydown", onKeyDown);
  }, [open]);
  const sections: Section[] = [
    { main: { href: "/admin", label: "Overview" }, links: [] },
    { main: { href: "/admin/leads", label: "Enquiries" }, links: [
      { href: "/admin/matching", label: "Tutor assignment" },
      { href: "/admin/follow-ups", label: "Enquiry follow-ups" },
      { href: "/admin/parent-enquiries", label: "Parent enquiries" },
    ] },
    { main: { href: "/admin/students", label: "Students" }, links: [
      { href: "/admin/onboarding", label: "Onboarding" },
      { href: "/admin/student-access", label: "Student access" },
      { href: "/admin/retention", label: "Student follow-up" },
    ] },
    { main: { href: "/admin/tutors", label: "Tutors" }, links: [
      { href: "/admin/tutor-applications", label: "Applications" },
    ] },
    { main: { href: "/admin/sessions", label: "Sessions", badge: openSessionRequests }, links: [
      { href: "/admin/progress", label: "Progress reports" },
    ] },
    { main: { href: "/admin/academic-courses", label: "Academic courses" }, links: [] },
    { main: { href: "/admin/finance", label: "Finance" }, links: [] },
    { main: { href: "/admin/requests", label: "Student support", badge: openGeneralSupport }, links: [] },
  ];
  const secondary: Item[] = [
    { href: "/admin/settings", label: "Settings" },
    { href: "/admin/notifications", label: "Notifications" },
  ];
  const academicActive = academicResourceTools.some(item => matches(pathname, item.href));
  const otherActive = otherAdminTools.some(item => matches(pathname, item.href));
  const additionalActive = academicActive || additionalAdminTools.some(item => matches(pathname, item.href));
  function renderLink(item: Item, sectionActive = false) {
    const active = matches(pathname, item.href);
    return (
      <Link key={item.href} href={item.href} prefetch={false} onClick={event => {
        if (event.metaKey || event.ctrlKey || event.shiftKey || event.altKey || event.defaultPrevented || event.button !== 0) return;
        if (open && toggleRef.current?.getClientRects().length) toggleRef.current.focus();
        setOpen(false);
      }}
        className={`admin-nav-link${active ? " is-active" : sectionActive ? " mat-admin-section-active" : ""}`}
        aria-current={pathname === item.href ? "page" : undefined}>
        <span>{item.label}</span>
        {item.badge === null ? <span className="mat-admin-nav-unknown" aria-label="Count unavailable" title="Count unavailable">—</span> : item.badge !== undefined && item.badge > 0 ? <strong className="admin-nav-badge">{item.badge}</strong> : null}
      </Link>
    );
  }
  return (
    <>
      <button ref={toggleRef} type="button" className="admin-nav-toggle" aria-expanded={open} aria-controls="admin-navigation" onClick={() => setOpen(v => !v)}>
        {open ? "Close menu" : "Menu"}<span aria-hidden="true">{open ? "−" : "+"}</span>
      </button>
      <nav id="admin-navigation" className={`admin-nav${open ? " is-open" : ""}`} aria-label="Admin navigation">
        <div className="admin-nav-group">
          <div className="admin-nav-group-title">Workspace</div>
          {sections.map(section => {
            const childActive = section.links.some(item => matches(pathname, item.href));
            const active = matches(pathname, section.main.href) || childActive;
            return <div key={section.main.href} className="mat-admin-nav-section">
              {renderLink(section.main, childActive)}
              {active && section.links.length > 0 && <div className="mat-admin-subnav" aria-label={`${section.main.label} tools`}>
                {section.links.map(item => renderLink(item))}
              </div>}
            </div>;
          })}
        </div>
        <div className="admin-nav-group mat-admin-secondary-nav">
          <div className="admin-nav-group-title">Account & system</div>
          {secondary.map(item => renderLink(item, item.href === "/admin/settings" && otherActive))}
          <details key={pathname} className="mat-admin-more" open={additionalActive || undefined}>
            <summary>Additional tools</summary>
            <div className="mat-admin-subnav">{additionalAdminTools.map(item => renderLink(item, item.href === "/admin/academic" && academicActive))}</div>
          </details>
        </div>
      </nav>
    </>
  );
}
