"use client";

import Link from "next/link";
import {
  usePathname,
} from "next/navigation";
import {
  useState,
} from "react";

type Props = {
  openSessionRequests: number;
  openGeneralSupport: number;
};

type NavItem = {
  href: string;
  label: string;
  badge?: number;
  exact?: boolean;
  external?: boolean;
};

type NavGroup = {
  label: string;
  items: NavItem[];
};

function isActive(
  pathname: string,
  item: NavItem,
) {
  if (item.external) {
    return false;
  }

  if (item.exact) {
    return pathname === item.href;
  }

  return (
    pathname === item.href ||
    pathname.startsWith(
      `${item.href}/`,
    )
  );
}

export default function AdminSidebarNav({
  openSessionRequests,
  openGeneralSupport,
}: Props) {
  const pathname =
    usePathname();

  const [
    open,
    setOpen,
  ] = useState(false);

  const groups: NavGroup[] = [
    {
      label: "Overview",
      items: [
        {
          href: "/admin",
          label: "Home",
          exact: true,
        },
        {
          href: "/admin/ai-operations",
          label: "AI Team",
        },
      ],
    },

    {
      label: "People",
      items: [
        {
          href: "/admin/leads",
          label: "Leads",
        },
        {
          href: "/admin/students",
          label: "Students",
        },
        {
          href: "/admin/tutors",
          label: "Tutors",
        },
      ],
    },

    {
      label: "Teaching",
      items: [
        {
          href: "/admin/sessions",
          label: "Sessions",
          badge:
            openSessionRequests,
        },
        {
          href: "/admin/matching",
          label: "Matching",
        },
        {
          href: "/admin/progress",
          label: "Progress",
        },
        {
          href: "/admin/retention",
          label: "Retention",
        },
        {
          href: "/admin/requests",
          label: "Requests",
          badge:
            openGeneralSupport,
        },
      ],
    },

    {
      label: "Academics",
      items: [
        {
          href: "/admin/academic",
          label: "Overview",
        },
        {
          href: "/admin/academic-courses",
          label: "Courses",
        },
        {
          href: "/admin/question-bank",
          label: "Assessments",
        },
        {
          href: "/admin/tutor-academy",
          label: "Tutor academy",
        },
        {
          href: "/admin/ai-tutor",
          label: "AI tutor",
        },
      ],
    },

    {
      label: "Growth",
      items: [
        {
          href: "/admin/content-growth",
          label: "Content & SEO",
        },
        {
          href: "/admin/analytics",
          label: "Analytics",
        },
        {
          href: "/admin/nurture",
          label: "Lead nurture",
        },
        {
          href: "/admin/testimonials",
          label: "Testimonials",
        },
      ],
    },

    {
      label: "Business",
      items: [
        {
          href: "/admin/business-intelligence",
          label: "Performance",
        },
      ],
    },

    {
      label: "System",
      items: [
        {
          href: "/admin/system-health",
          label: "System health",
        },
        {
          href: "/admin/notifications",
          label: "Notifications",
        },
        {
          href: "/admin/settings",
          label: "Settings",
        },
      ],
    },
  ];

  return (
    <>
      <button
        type="button"
        className="admin-nav-toggle"
        aria-expanded={open}
        aria-controls="admin-navigation"
        onClick={() =>
          setOpen(
            (value) => !value,
          )
        }
      >
        Menu
      </button>

      <nav
        id="admin-navigation"
        className={`admin-nav ${
          open
            ? "is-open"
            : ""
        }`}
        aria-label="Admin navigation"
      >
        {groups.map(
          (group) => (
            <div
              className="admin-nav-group"
              key={group.label}
            >
              <div className="admin-nav-group-title">
                {group.label}
              </div>

              <div className="admin-nav-group-links">
                {group.items.map(
                  (item) => {
                    const active =
                      isActive(
                        pathname,
                        item,
                      );

                    return (
                      <Link
                        key={
                          item.href
                        }
                        href={
                          item.href
                        }
                        target={
                          item.external
                            ? "_blank"
                            : undefined
                        }
                        rel={
                          item.external
                            ? "noreferrer"
                            : undefined
                        }
                        className={`admin-nav-link ${
                          active
                            ? "is-active"
                            : ""
                        }`}
                        onClick={() =>
                          setOpen(
                            false,
                          )
                        }
                      >
                        <span>
                          {
                            item.label
                          }
                        </span>

                        {!!item.badge && (
                          <strong className="admin-nav-badge">
                            {
                              item.badge
                            }
                          </strong>
                        )}
                      </Link>
                    );
                  },
                )}
              </div>
            </div>
          ),
        )}
      </nav>
    </>
  );
}
