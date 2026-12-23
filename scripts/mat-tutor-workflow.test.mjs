import test from 'node:test';
import assert from 'node:assert/strict';
import { needsLessonRecord, isAssignmentOverdue } from '../lib/tutor-workflow.ts';

const start = Date.parse('2026-12-23T12:00:00Z');
const lesson = { status: 'planned', scheduled_for: new Date(start).toISOString(), duration_minutes: 90 };
const cases = [
  ['future lesson', lesson, start - 1, false],
  ['at scheduled start', lesson, start, false],
  ['during lesson', lesson, start + 60_000, false],
  ['at scheduled end', lesson, start + 90 * 60_000, true],
  ['actual meeting ended early', {...lesson, zoom_ended_at: new Date(start + 60_000).toISOString()}, start + 60_000, true],
  ['future meeting end timestamp', {...lesson, zoom_ended_at: new Date(start + 60_000).toISOString()}, start, false],
  ['already completed', {...lesson, status: 'completed'}, start + 100 * 60_000, false],
  ['cancelled', {...lesson, status: 'cancelled'}, start + 100 * 60_000, false],
  ['missing duration', {...lesson, duration_minutes: null}, start + 100 * 60_000, false],
  ['invalid date', {...lesson, scheduled_for: 'invalid'}, start, false],
];
for (const [name, row, time, expected] of cases) {
  test(name, () => assert.equal(needsLessonRecord(row, time), expected));
}
for (const [name, due, status, expected] of [
  ['late assignment', '2026-12-22', 'assigned', true],
  ['due today', '2026-12-23', 'assigned', false],
  ['submitted assignment', '2026-12-22', 'submitted', false],
  ['reviewed assignment', '2026-12-22', 'reviewed', false],
  ['missing due date', null, 'assigned', false],
]) {
  test(name, () => assert.equal(isAssignmentOverdue(due, status, '2026-12-23'), expected));
}
