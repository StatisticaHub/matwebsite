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
      slots: value ? [] : day.slots,
    }));
  }

  return (
    <div className="tutor-availability-week">
      {days.map((day) => (
        <section
          key={day.date}
          className={`tutor-availability-day ${
            day.unavailable ? "is-unavailable" : ""
          }`}
        >
          <div className="tutor-availability-day-head">
            <div>
              <strong>{day.label}</strong>
              <span>{day.date}</span>
            </div>

            <label className="tutor-availability-unavailable">
              <input
                type="checkbox"
                name={`unavailable_${day.date}`}
                value="yes"
                checked={day.unavailable}
                onChange={(event) =>
                  toggleUnavailable(
                    day.date,
                    event.target.checked,
                  )
                }
              />
              <span>Unavailable</span>
            </label>
          </div>

          {!day.unavailable && (
            <>
              <div className="tutor-availability-slots">
                {day.slots.map((slot, index) => (
                  <div
                    key={`${day.date}-${index}`}
                    className="tutor-availability-slot"
                  >
                    <label>
                      <span>From</span>
                      <input
                        type="time"
                        name={`slot_${day.date}_${index}_start`}
                        value={slot.start}
                        onChange={(event) =>
                          updateSlot(
                            day.date,
                            index,
                            "start",
                            event.target.value,
                          )
                        }
                        required
                      />
                    </label>

                    <span className="tutor-availability-slot-arrow">
                      →
                    </span>

                    <label>
                      <span>To</span>
                      <input
                        type="time"
                        name={`slot_${day.date}_${index}_end`}
                        value={slot.end}
                        onChange={(event) =>
                          updateSlot(
                            day.date,
                            index,
                            "end",
                            event.target.value,
                          )
                        }
                        required
                      />
                    </label>

                    <button
                      type="button"
                      className="tutor-availability-remove"
                      onClick={() =>
                        removeSlot(day.date, index)
                      }
                    >
                      Remove
                    </button>
                  </div>
                ))}
              </div>

              <button
                type="button"
                className="tutor-secondary-button tutor-availability-add"
                onClick={() => addSlot(day.date)}
              >
                + Add time
              </button>

              {!day.slots.length && (
                <p className="tutor-availability-empty">
                  No availability added for this date.
                </p>
              )}
            </>
          )}
        </section>
      ))}
    </div>
  );
}
