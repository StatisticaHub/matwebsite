"use client";

import { useState } from "react";
import Link from "next/link";
import { estimateGuideCost, planningMinutes, planningSessions, tutoringGuideRates } from "@/lib/public-pricing";

export default function MatFeePlanner() {
  const [level, setLevel] = useState<string>(tutoringGuideRates[0].level);
  const [minutes, setMinutes] = useState<number>(60);
  const [sessions, setSessions] = useState<number>(1);
  const total = estimateGuideCost(level, minutes, sessions);
  const money = (value: number) => new Intl.NumberFormat("en-GB", { style: "currency", currency: "GBP" }).format(value);
  const support = sessions === 1 ? "One-off topic session" : "Regular 1:1 tutoring";
  const href = `/find-a-tutor?${new URLSearchParams({ level, support, minutes: String(minutes), sessions: String(sessions) }).toString()}#tutoring-enquiry`;
  return <div className="mat-a035-planner">
    <div className="mat-a035-controls">
      <label>Academic level<select value={level} onChange={event => setLevel(event.target.value)}>{tutoringGuideRates.map(rate => <option key={rate.level} value={rate.level}>{rate.title}</option>)}</select></label>
      <label>Illustrative session length<select value={minutes} onChange={event => setMinutes(Number(event.target.value))}>{planningMinutes.map(value => <option key={value} value={value}>{value} minutes</option>)}</select></label>
      <label>Number of sessions<select value={sessions} onChange={event => setSessions(Number(event.target.value))}>{planningSessions.map(value => <option key={value} value={value}>{value}</option>)}</select></label>
    </div>
    <div className="mat-a035-estimate">
      <p className="mat2-kicker">Illustrative starting-rate estimate</p>
      <div role="status" aria-live="polite"><strong className="mat-a035-total">{total === null ? "Request a quote" : money(total)}</strong><p>{sessions} {sessions === 1 ? "session" : "sessions"} · {minutes} minutes each · {minutes * sessions / 60} teaching hours</p></div>
      <p>This is not a booking, offer or final quote. No bundle discount is assumed. Session length, availability and actual fees are agreed separately.</p>
      <Link href={href} className="mat2-primary">Discuss your tutoring plan</Link>
      <p className="mat-a035-note">Your academic level, type of support and illustrative session plan will be carried into the enquiry. You can edit them before sending.</p>
    </div>
  </div>;
}
