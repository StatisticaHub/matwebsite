import HomeworkSubmissionForm from "@/components/HomeworkSubmissionForm";
import LearningMaterialUploadForm from "@/components/LearningMaterialUploadForm";
import LearningMaterialsList from "@/components/LearningMaterialsList";

export default function HomeworkAssignmentSubmission({
  token,
  engagementId,
  homeworkId,
  homeworkTitle,
  existing,
  materials,
  timeZone,
  readOnly = false,
  filesUnavailable = false,
}: {
  token: string;
  engagementId: string;
  homeworkId: string;
  homeworkTitle: string;
  existing:
    | {
        note: string | null;
        submission_url: string | null;
      }
    | null;
  materials: any[];
  timeZone?: string | null;
  readOnly?: boolean;
  filesUnavailable?: boolean;
}) {
  return (
    <div className="portal-assignment-submission-workspace">
      <div className="portal-assignment-submission-head">
        <div>
          <span className="portal-kicker">Your submission</span>
          <strong>{readOnly ? "Submission archive" : "Upload your work for this assignment"}</strong>
        </div>

        {materials.length > 0 && (
          <span className="portal-assignment-file-count">
            {materials.length} file{materials.length === 1 ? "" : "s"} uploaded
          </span>
        )}
      </div>

      {materials.length > 0 && (
        <div className="portal-assignment-existing-files">
          <LearningMaterialsList
            materials={materials}
            viewerRole="student"
            timeZone={timeZone}
            downloadBaseUrl={`/api/portal/${encodeURIComponent(token)}/materials`}
            emptyText=""
          />
        </div>
      )}

      {readOnly ? <div className="portal-assignment-note-box">
        <p>This assignment is closed. Your saved work remains available to review.</p>
        {filesUnavailable ? <p role="alert">Attached files are temporarily unavailable.</p> : materials.length === 0 && <p>No attached files.</p>}
        {existing?.note && <p style={{ whiteSpace: "pre-wrap" }}>{existing.note}</p>}
        {existing?.submission_url && <p>Saved link: <span style={{ overflowWrap: "anywhere" }}>{existing.submission_url}</span></p>}
      </div> : <>
      <div className="portal-assignment-upload-box">
        <LearningMaterialUploadForm
          role="student"
          endpoint={`/api/portal/${encodeURIComponent(token)}/materials?homework=${encodeURIComponent(homeworkId)}`}
          engagementId={engagementId}
          defaultCategory="submission"
          compact
        />
      </div>

      <div className="portal-assignment-note-box">
        <HomeworkSubmissionForm
          token={token}
          homeworkId={homeworkId}
          existing={existing}
        />

        <small>
          Files uploaded here stay attached to “{homeworkTitle}”. Add a note
          or external link only if it helps your tutor review the work.
        </small>
      </div>
      </>}
    </div>
  );
}
