"use client";

import Link from "next/link";
import { usePathname } from "next/navigation";
import { useState } from "react";

type Props = { openSessionRequests: number; openGeneralSupport: number };
type Item = { href: string; label: string; badge?: number };
type Section = { main: Item; links: Item[] };

function matches(path: string, href: string) {
  return path === href || (href !== "/admin" && path.startsWith(`${href}/`));
}

export default function AdminSidebarNav({ openSessionRequests, openGeneralSupport }: Props) {
  const pathname = usePathname();
  const [open, setOpen] = useState(false);
  const sections: Section[] = [
    { main: { href: "/admin", label: "Overview" }, links: [] },
    { main: { href: "/admin/students", label: "Students" }, links: [
      { href: "/admin/leads", label: "Enquiries" },
      { href: "/admin/onboarding", label: "Onboarding" },
      { href: "/admin/matching", label: "Tutor assignment" },
      { href: "/admin/student-access", label: "Student access" },
      { href: "/admin/portals", label: "Portal management" },
      { href: "/admin/requests", label: "Student support", badge: openGeneralSupport },
      { href: "/admin/follow-ups", label: "Follow-ups" },
      { href: "/admin/retention", label: "Student follow-up" },
    ] },
    { main: { href: "/admin/tutors", label: "Tutors" }, links: [
      { href: "/admin/tutor-applications", label: "Applications" },
      { href: "/admin/tutor-academy", label: "Tutor training" },
    ] },
    { main: { href: "/admin/sessions", label: "Sessions", badge: openSessionRequests }, links: [
      { href: "/admin/progress", label: "Progress reports" },
    ] },
    { main: { href: "/admin/academic", label: "Academics" }, links: [
      { href: "/admin/academic-courses", label: "Courses" },
      { href: "/admin/academic-knowledge", label: "Knowledge library" },
      { href: "/admin/question-bank", label: "Assessments" },
      { href: "/admin/academic-publishing", label: "Publishing" },
    ] },
    { main: { href: "/admin/finance", label: "Finance" }, links: [{ href: "/admin/business-intelligence", label: "Business reports" }] },
  ];
  const secondary: Item[] = [
    { href: "/admin/settings", label: "Settings" },
    { href: "/admin/notifications", label: "Notifications" },
    { href: "/admin/system-health", label: "System health" },
  ];
  const advanced: Item[] = [
    { href: "/admin/testimonials", label: "Testimonials" },
    { href: "/admin/analytics", label: "Analytics" },
    { href: "/admin/ga4-lifecycle", label: "Website analytics lifecycle" },
    { href: "/admin/content-growth", label: "Content & SEO" },
    { href: "/admin/nurture", label: "Lead nurture" },
    { href: "/admin/teaching-intelligence", label: "Teaching intelligence" },
    { href: "/admin/ai-tutor", label: "AI tutor" },
    { href: "/admin/ai-operations", label: "AI operations" },
  ];
  function renderLink(item: Item, sectionActive = false) {
    const active = matches(pathname, item.href);
    return (
      <Link key={item.href} href={item.href} onClick={() => setOpen(false)}
        className={`admin-nav-link${active ? " is-active" : sectionActive ? " mat-admin-section-active" : ""}`}
        aria-current={pathname === item.href ? "page" : undefined}>
        <span>{item.label}</span>
        {!!item.badge && <strong className="admin-nav-badge">{item.badge}</strong>}
      </Link>
    );
  }
  return (
    <>
      <button type="button" className="admin-nav-toggle" aria-expanded={open} aria-controls="admin-navigation" onClick={() => setOpen(v => !v)}>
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
          {secondary.map(item => renderLink(item))}
          <details key={pathname} className="mat-admin-more" open={advanced.some(item => matches(pathname, item.href)) || undefined}>
            <summary>Additional tools</summary>
            <div className="mat-admin-subnav">{advanced.map(item => renderLink(item))}</div>
          </details>
        </div>
      </nav>
    </>
  );
}
