"use client";

import Link from "next/link";
import type { ComponentProps, ReactNode } from "react";

type Props = Omit<ComponentProps<typeof Link>, "children"> & {
  children: ReactNode;
  trackingId: string;
  contentType?: string;
};

// Preserve link props and callers while analytics is paused.
export default function TrackedLink({ children, trackingId: _trackingId, contentType: _contentType, ...props }: Props) {
  return <Link {...props}>{children}</Link>;
}
