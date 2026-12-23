// Publication flags alone are not permission to release a recording.
export function hasRecordingRelease(row: {
  release_student_id?: string | null;
  release_tutor_id?: string | null;
  release_reviewed_by?: string | null;
  release_reviewed_at?: string | null;
}, role: 'student' | 'tutor', accountId: string | null | undefined) {
  if (!accountId || !row.release_reviewed_by || !row.release_reviewed_at) return false;
  const reviewed = Date.parse(row.release_reviewed_at);
  return Number.isFinite(reviewed) && reviewed <= Date.now() &&
    (role === 'student' ? row.release_student_id : row.release_tutor_id) === accountId;
}
