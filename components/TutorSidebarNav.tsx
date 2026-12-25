"use client";

import MatWorkspaceNav from "./MatWorkspaceNav";
import Link from "next/link";
import { usePathname } from "next/navigation";
import TutorSignOutButton from "@/components/TutorSignOutButton";

type Props = { tutorName: string; email: string };
const groups = [
  { label: "Teaching", items: [
    { href: "/tutor", label: "Overview" },
    { href: "/tutor/students", label: "My students" },
    { href: "/tutor/sessions", label: "Sessions" },
    { href: "/tutor/assignments", label: "Assignments" },
    { href: "/tutor/materials", label: "Teaching library" },
    { href: "/tutor/progress", label: "Student progress" },
  ] },
  { label: "Teaching operations", items: [
    { href: "/tutor/earnings", label: "My earnings" },
    { href: "/tutor/availability", label: "Availability" },
    { href: "/tutor/trials", label: "Trial sessions" },
  ] },
  { label: "Professional development", items: [
    { href: "/tutor/training", label: "My training" },
    { href: "/tutor/retention", label: "Student follow-up" },
  ] },
  { label: "Account", items: [
    { href: "/tutor/account", label: "My account" },
  ] },
];

export default function TutorSidebarNav({ tutorName, email }: Props) {
  const pathname = usePathname();
  return (
    <>
      <MatWorkspaceNav className="tutor-sidebar-nav" label="Tutor workspace" studentDisclosure>
        {groups.map(group => (
          <div className="mat-tutor-nav-group" key={group.label}>
            <span className="tutor-nav-label">{group.label}</span>
            {group.items.map(item => {
              const active = item.href === "/tutor" ? pathname === item.href : pathname === item.href || pathname.startsWith(`${item.href}/`);
              return <Link key={item.href} href={item.href} prefetch={false} className={active ? "is-active" : undefined} aria-current={pathname === item.href ? "page" : undefined}>{item.label}</Link>;
            })}
          </div>
        ))}
      </MatWorkspaceNav>
      <div className="tutor-sidebar-footer mat-tutor-account">
        <div><span>{tutorName}</span><small>{email}</small></div>
        <Link href="/" className="mat-tutor-site-link">Public website ↗</Link>
        <TutorSignOutButton />
      </div>
    </>
  );
}
