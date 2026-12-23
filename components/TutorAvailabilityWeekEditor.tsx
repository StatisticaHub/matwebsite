"use client";

import { useState } from "react";

type Slot = {
  start: string;
  end: string;
};

type Day = {
  date: string;
  label: string;
  unavailable: boolean;
  slots: Slot[];
};

export default function TutorAvailabilityWeekEditor({
  days: initialDays,
}: {
  days: Day[];
}) {
  const [days, setDays] = useState(initialDays);

  function updateDay(
    date: string,
    updater: (day: Day) => Day,
  ) {
    setDays((current) =>
      current.map((day) =>
        day.date === date ? updater(day) : day,
      ),
    );
  }

  function addSlot(date: string) {
    updateDay(date, (day) => ({
      ...day,
      unavailable: false,
      slots: [
        ...day.slots,
        {
          start: "09:00",
          end: "10:00",
        },
      ],
    }));
  }

  function removeSlot(date: string, index: number) {
    updateDay(date, (day) => ({
      ...day,
      slots: day.slots.filter((_, i) => i !== index),
    }));
  }

  function updateSlot(
    date: string,
    index: number,
    field: "start" | "end",
    value: string,
  ) {
    updateDay(date, (day) => ({
      ...day,
      slots: day.slots.map((slot, i) =>
        i === index
          ? {
              ...slot,
              [field]: value,
            }
          : slot,
      ),
    }));
  }

  function toggleUnavailable(date: string, value: boolean) {
    updateDay(date, (day) => ({
      ...day,
      unavailable: value,
      // Keep unsaved slots when toggling, so the action is reversible.
      slots: day.slots,
    }));
  }

  const slotCount = days.reduce((total, day) => total + (day.unavailable ? 0 : day.slots.length), 0);
  const teachingDays = days.filter((day) => !day.unavailable && day.slots.length > 0).length;
  const blockedDays = days.filter((day) => day.unavailable).length;

  return (
    <div className="mat-availability-editor">
      <div className="mat-availability-summary" aria-live="polite">
        <span><strong>{teachingDays}</strong> days with times</span>
        <span><strong>{slotCount}</strong> time slots</span>
        <span><strong>{blockedDays}</strong> unavailable days</span>
      </div>
      <div className="mat-availability-days">
        {days.map((day) => (
          <section key={day.date} className={`mat-availability-day ${day.unavailable ? "is-unavailable" : ""}`} aria-label={day.label}>
            <div className="mat-availability-day-title">
              <strong>{day.label}</strong>
              <small>{day.unavailable ? "Unavailable" : day.slots.length ? `${day.slots.length} time ${day.slots.length === 1 ? "slot" : "slots"}` : "No times set"}</small>
            </div>
            <div className="mat-availability-times">
              {!day.unavailable && day.slots.map((slot, index) => (
                <div key={`${day.date}-${index}`} className="mat-availability-time">
                  <label><span>From</span><input type="time" name={`slot_${day.date}_${index}_start`} value={slot.start} onChange={(e) => updateSlot(day.date, index, "start", e.target.value)} required /></label>
                  <label><span>To</span><input type="time" name={`slot_${day.date}_${index}_end`} value={slot.end} onChange={(e) => updateSlot(day.date, index, "end", e.target.value)} required /></label>
                  <button type="button" className="mat-availability-remove" aria-label={`Remove time ${index + 1} on ${day.label}`} onClick={() => removeSlot(day.date, index)}>Remove</button>
                  {slot.start && slot.end && slot.end <= slot.start && <small className="mat-availability-error" role="status">End must be later than start.</small>}
                </div>
              ))}
              {!day.unavailable && <button type="button" className="mat-availability-add" onClick={() => addSlot(day.date)}>+ Add time</button>}
            </div>
            <label className="mat-availability-block"><input type="checkbox" name={`unavailable_${day.date}`} value="yes" checked={day.unavailable} onChange={(e) => toggleUnavailable(day.date, e.target.checked)} /><span>Unavailable</span></label>
          </section>
        ))}
      </div>
    </div>
  );
}
