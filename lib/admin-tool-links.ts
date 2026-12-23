/** Navigation only: these links do not grant access or change tool execution. */
export const additionalAdminTools = [
  { href: "/admin/system-health", label: "System health", description: "Inspect operational integrations." },
  { href: "/admin/portals", label: "Portal management", description: "Manage existing portal links." },
  { href: "/admin/testimonials", label: "Testimonials", description: "Review and approve student feedback." },
  { href: "/admin/content-growth", label: "Content & SEO", description: "Maintain website content and search visibility." },
  { href: "/admin/academic", label: "Academic resources", description: "Manage the knowledge library, assessments and publishing." },
  { href: "/admin/business-intelligence", label: "Business reports", description: "Review existing business reports." },
] as const;

export const academicResourceTools = [
  { href: "/admin/academic-knowledge", label: "Knowledge library", description: "Review existing concepts and teaching content." },
  { href: "/admin/question-bank", label: "Assessments", description: "Manage the existing question bank." },
  { href: "/admin/academic-publishing", label: "Publishing", description: "Review content and delivery publication controls." },
] as const;

export const otherAdminTools = [
  { href: "/admin/tutor-academy", label: "Tutor training", description: "Existing training material; further development deferred." },
  { href: "/admin/analytics", label: "Analytics", description: "Existing analytics tools and reports." },
  { href: "/admin/ga4-lifecycle", label: "Website analytics lifecycle", description: "Google Analytics paused; historical records retained for review." },
  { href: "/admin/teaching-intelligence", label: "Teaching intelligence", description: "Existing academic tools; further development deferred." },
  { href: "/admin/nurture", label: "Enquiry email archive", description: "Historical email records; automated nurture disabled." },
  { href: "/admin/ai-tutor", label: "AI tutor (paused)", description: "Experimental AI tutor execution disabled." },
  { href: "/admin/ai-operations", label: "AI operations archive", description: "Historical operations; AI execution disabled." },
] as const;
