/** Parse the existing date-specific availability form before any database writes. */
export function isAvailabilityDate(value: string): boolean {
  if (!/^\d{4}-\d{2}-\d{2}$/.test(value)) return false;
  const date = new Date(`${value}T12:00:00Z`);
  return Number.isFinite(date.getTime()) && date.toISOString().slice(0, 10) === value;
}

export function availabilityWeekDates(weekStart: string): string[] {
  if (!isAvailabilityDate(weekStart)) throw new Error("Invalid availability week.");
  const start = new Date(`${weekStart}T12:00:00Z`);
  if (start.getUTCDay() !== 1) throw new Error("Availability week must start on Monday.");
  return Array.from({ length: 7 }, (_, i) => {
    const date = new Date(start);
    date.setUTCDate(date.getUTCDate() + i);
    return date.toISOString().slice(0, 10);
  });
}

export type AvailabilityRow = {
  tutor_id: string;
  availability_date: string;
  mode: "available" | "unavailable";
  start_time: string | null;
  end_time: string | null;
};

export function parseAvailabilityRows(formData: FormData, tutorId: string, weekDates: string[]): AvailabilityRow[] {
  const rows: AvailabilityRow[] = [];
  const validTime = /^(?:[01]\d|2[0-3]):[0-5]\d$/;
  for (const date of weekDates) {
    if (formData.get(`unavailable_${date}`) === "yes") {
      rows.push({ tutor_id: tutorId, availability_date: date, mode: "unavailable", start_time: null, end_time: null });
      continue;
    }
    const slots = new Map<string, { start?: string; end?: string }>();
    for (const [key, raw] of formData.entries()) {
      const match = /^slot_(\d{4}-\d{2}-\d{2})_(\d+)_(start|end)$/.exec(key);
      if (!match || match[1] !== date) continue;
      const slot = slots.get(match[2]) || {};
      const field = match[3] as "start" | "end";
      if (slot[field] !== undefined) throw new Error(`Duplicate time field on ${date}.`);
      slot[field] = String(raw).trim();
      slots.set(match[2], slot);
    }
    for (const { start, end } of slots.values()) {
      if (!start || !end || !validTime.test(start) || !validTime.test(end) || end <= start) {
        throw new Error(`Enter a valid time range on ${date}. End must be later than start.`);
      }
      rows.push({ tutor_id: tutorId, availability_date: date, mode: "available", start_time: start, end_time: end });
    }
  }
  return rows;
}
