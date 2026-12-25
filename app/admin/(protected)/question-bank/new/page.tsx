import { getAdminSession } from "@/lib/admin-auth";
import { redirect as redirectAdmin } from "next/navigation";
import Link from "next/link";
import {
  createAcademicQuestion,
} from "@/app/admin/academic-question-actions";
import { createAdminClient } from "@/lib/supabase/admin";
import styles from "../question-bank.module.css";

type Concept = {
  id: string;
  name: string;
  slug: string;
};

type Objective = {
  id: string;
  concept_id: string;
  objective: string;
  objective_type: string;
  sort_order: number;
};

type SearchParams =
  Record<
    string,
    string | string[] | undefined
  >;

function firstParam(
  value: string | string[] | undefined,
) {
  return Array.isArray(value)
    ? value[0] || ""
    : value || "";
}

function label(value: string) {
  return value
    .replaceAll("_", " ")
    .replace(/\b\w/g, (letter) =>
      letter.toUpperCase(),
    );
}

export default async function NewQuestionPage({
  searchParams,
}: {
  searchParams: Promise<SearchParams>;
}) {
  const query = await searchParams;
  if (!(await getAdminSession())) redirectAdmin("/admin/login");
  const supabase = createAdminClient();

  const [
    conceptResult,
    objectiveResult,
  ] = await Promise.all([
    supabase
      .from("academic_concepts")
      .select("id,name,slug")
      .order("name"),

    supabase
      .from("academic_learning_objectives")
      .select(
        "id,concept_id,objective,objective_type,sort_order",
      )
      .order("sort_order"),
  ]);

  if (conceptResult.error) {
    throw new Error(
      conceptResult.error.message,
    );
  }

  if (objectiveResult.error) {
    throw new Error(
      objectiveResult.error.message,
    );
  }

  const concepts =
    (conceptResult.data || []) as Concept[];

  const objectives =
    (objectiveResult.data || []) as Objective[];

  const conceptById = new Map(
    concepts.map((concept) => [
      concept.id,
      concept,
    ]),
  );

  const error = firstParam(query.error);

  return (
    <div className="admin-page">
      <div className={styles.breadcrumbs}>
        <Link href="/admin/question-bank">
          Question bank
        </Link>
        <span>›</span>
        <span>Create question</span>
      </div>

      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">
            Question Authoring v0.2
          </span>

          <h1>Create canonical question</h1>

          <p className={styles.authoringIntro}>
            Start a governed draft in the MAT
            Question Bank. You can add answer
            options, progressive hints and the
            canonical solution after creation.
          </p>
        </div>

        <Link
          href="/admin/question-bank"
          className="admin-secondary-button"
        >
          ← Question bank
        </Link>
      </header>

      {error ? (
        <div className="admin-alert error">
          {error}
        </div>
      ) : null}

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">
              Draft metadata
            </span>
            <h2>Question foundation</h2>
          </div>

          <span className={styles.draftBadge}>
            Draft
          </span>
        </div>

        <form
          action={createAcademicQuestion}
          className={styles.authoringForm}
        >
          <div className={styles.formGrid}>
            <label
              className={`${styles.field} ${styles.fieldWide}`}
            >
              <span>Question title</span>
              <input
                type="text"
                name="title"
                placeholder="e.g. Interpreting the arithmetic mean"
              />
              <small>
                Internal/editorial title. The
                learner-facing prompt is entered
                separately.
              </small>
            </label>

            <label
              className={`${styles.field} ${styles.fieldWide}`}
            >
              <span>Slug *</span>
              <input
                type="text"
                name="slug"
                required
                pattern="[a-z0-9]+(?:-[a-z0-9]+)*"
                placeholder="stats-mean-interpretation-002"
              />
              <small>
                Lowercase letters, numbers and
                hyphens only. Slugs become immutable
                after creation.
              </small>
            </label>

            <label
              className={`${styles.field} ${styles.fieldWide}`}
            >
              <span>Question prompt *</span>
              <textarea
                name="prompt"
                required
                rows={7}
                placeholder="Write the complete learner-facing question..."
              />
            </label>

            <label className={styles.field}>
              <span>Question type *</span>
              <select
                name="questionType"
                defaultValue="multiple_choice"
                required
              >
                <option value="multiple_choice">
                  Multiple choice
                </option>
                <option value="true_false">
                  True / false
                </option>
                <option value="short_answer">
                  Short answer
                </option>
                <option value="numeric">
                  Numeric
                </option>
                <option value="calculation">
                  Calculation
                </option>
                <option value="interpretation">
                  Interpretation
                </option>
                <option value="proof">
                  Proof
                </option>
                <option value="code">
                  Code
                </option>
                <option value="extended_response">
                  Extended response
                </option>
              </select>
            </label>

            <label className={styles.field}>
              <span>Difficulty *</span>
              <select
                name="difficulty"
                defaultValue="2"
                required
              >
                {[1, 2, 3, 4, 5].map(
                  (difficulty) => (
                    <option
                      key={difficulty}
                      value={difficulty}
                    >
                      {difficulty}/5
                    </option>
                  ),
                )}
              </select>
            </label>

            <label className={styles.field}>
              <span>Cognitive level *</span>
              <select
                name="cognitiveLevel"
                defaultValue="understand"
                required
              >
                {[
                  "remember",
                  "understand",
                  "apply",
                  "analyse",
                  "evaluate",
                  "create",
                ].map((level) => (
                  <option
                    key={level}
                    value={level}
                  >
                    {label(level)}
                  </option>
                ))}
              </select>
            </label>

            <label className={styles.field}>
              <span>Estimated minutes</span>
              <input
                type="number"
                name="estimatedMinutes"
                min="1"
                step="1"
                placeholder="5"
              />
            </label>

            <label className={styles.field}>
              <span>Marks</span>
              <input
                type="number"
                name="marks"
                min="0"
                step="0.5"
                placeholder="1"
              />
            </label>

            <label className={styles.field}>
              <span>Primary concept *</span>
              <select
                name="conceptId"
                required
                defaultValue=""
              >
                <option value="" disabled>
                  Select a canonical concept
                </option>

                {concepts.map((concept) => (
                  <option
                    key={concept.id}
                    value={concept.id}
                  >
                    {concept.name}
                  </option>
                ))}
              </select>
              <small>
                Exactly one primary concept is
                required when the draft is created.
              </small>
            </label>

            <label
              className={`${styles.field} ${styles.fieldWide}`}
            >
              <span>
                Learning objective
              </span>

              <select
                name="objectiveId"
                defaultValue=""
              >
                <option value="">
                  No objective yet
                </option>

                {objectives.map((objective) => {
                  const concept =
                    conceptById.get(
                      objective.concept_id,
                    );

                  return (
                    <option
                      key={objective.id}
                      value={objective.id}
                    >
                      {concept?.name ||
                        "Unknown concept"}
                      {" — "}
                      {label(
                        objective.objective_type,
                      )}
                      {": "}
                      {objective.objective}
                    </option>
                  );
                })}
              </select>

              <small>
                If selected, the objective must
                belong to the chosen primary
                concept. The backend enforces this.
              </small>
            </label>

            <label
              className={`${styles.field} ${styles.fieldWide}`}
            >
              <span>Source / provenance note</span>
              <textarea
                name="sourceNote"
                rows={4}
                placeholder="Human-authored, curriculum source, textbook reference, adaptation note..."
              />
            </label>
          </div>

          <div className={styles.authoringActions}>
            <Link
              href="/admin/question-bank"
              className="admin-secondary-button"
            >
              Cancel
            </Link>

            <button
              type="submit"
              className="admin-primary-button"
            >
              Create draft question
            </button>
          </div>
        </form>
      </section>
    </div>
  );
}
