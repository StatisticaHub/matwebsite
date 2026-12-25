import { getAdminSession } from "@/lib/admin-auth";
import { redirect as redirectAdmin } from "next/navigation";
import Link from "next/link";
import { notFound } from "next/navigation";
import { createAdminClient } from "@/lib/supabase/admin";
import AcademicMarkdown from "@/components/AcademicMarkdown";
import {
  transitionAcademicContentBlock,
  updateAcademicContentBlock,
} from "@/app/admin/academic-knowledge-actions";
import styles from "../academic-knowledge.module.css";

export const metadata = { title: "Academic Concept" };
export const dynamic = "force-dynamic";

const contentBlockTypes = [
  "explanation",
  "intuition",
  "derivation",
  "worked_example",
  "misconception",
  "teaching_strategy",
  "summary",
  "note",
  "definition",
  "notation",
  "assumption",
  "theorem",
  "lemma",
  "proposition",
  "proof",
  "counterexample",
  "edge_case",
  "application",
  "interpretation",
  "common_error",
  "computational_example",
  "r_lab",
  "python_lab",
  "code_lab",
  "exam_strategy",
  "research_connection",
  "historical_note",
  "further_reading",
  "reference",
];

const academicLevels = [
  "general",
  "foundation",
  "secondary",
  "introductory_undergraduate",
  "intermediate_undergraduate",
  "advanced_undergraduate",
  "masters",
  "advanced_masters",
  "doctoral",
  "research",
];

type Params = Promise<{ conceptId: string }>;
type Search = Promise<Record<string, string | string[] | undefined>>;

function firstParam(
  value: string | string[] | undefined,
) {
  return Array.isArray(value) ? value[0] || "" : value || "";
}

type Objective = {
  id: string;
  objective: string;
  objective_type: string;
  sort_order: number;
};

type ContentBlock = {
  id: string;
  block_type: string;
  title: string | null;
  body: string;

  academic_level: string;
  rigor_level: number | null;
  estimated_reading_minutes: number | null;

  learning_purpose: string | null;
  audience_note: string | null;
  prerequisites_note: string | null;

  lifecycle_status: string;
  sort_order: number;

  source_note: string | null;

  reviewed_at: string | null;
  review_notes: string | null;
};

type Relation = {
  id: string;
  source_concept_id: string;
  target_concept_id: string;
  relation_type: string;
  note: string | null;
};

type ReviewEvent = {
  id: string;
  event_type: string;
  from_status: string | null;
  to_status: string | null;
  reviewer_email: string | null;
  note: string | null;
  created_at: string;
  title_snapshot: string | null;
};

type RelatedConcept = {
  id: string;
  name: string;
  slug: string;
};

function label(value: string) {
  return value.replaceAll("_", " ");
}

function eventDate(value: string) {
  return `${new Intl.DateTimeFormat("en-GB", {
    dateStyle: "medium",
    timeStyle: "short",
    timeZone: "UTC",
  }).format(new Date(value))} UTC`;
}

export default async function AcademicConceptPage({
  params,
  searchParams,
}: {
  params: Params;
  searchParams: Search;
}) {
  const { conceptId } = await params;
  const query = await searchParams;
  if (!(await getAdminSession())) redirectAdmin("/admin/login");
  const supabase = createAdminClient();

  const { data: concept, error: conceptError } = await supabase
    .from("academic_concepts")
    .select(
      "id,topic_id,slug,name,summary,difficulty,estimated_learning_minutes,lifecycle_status,reviewed_at,review_notes",
    )
    .eq("id", conceptId)
    .maybeSingle();

  if (conceptError) {
    throw new Error(conceptError.message);
  }

  if (!concept) {
    notFound();
  }

  const { data: topic, error: topicError } = await supabase
    .from("academic_topics")
    .select("id,domain_id,slug,name,lifecycle_status")
    .eq("id", concept.topic_id)
    .single();

  if (topicError) throw new Error(topicError.message);

  const { data: domain, error: domainError } = await supabase
    .from("academic_domains")
    .select("id,subject_id,slug,name,lifecycle_status")
    .eq("id", topic.domain_id)
    .single();

  if (domainError) throw new Error(domainError.message);

  const { data: subject, error: subjectError } = await supabase
    .from("academic_subjects")
    .select("id,slug,name,lifecycle_status")
    .eq("id", domain.subject_id)
    .single();

  if (subjectError) throw new Error(subjectError.message);

  const [
    objectiveResult,
    contentResult,
    relationResult,
    reviewHistoryResult,
  ] = await Promise.all([
      supabase
        .from("academic_learning_objectives")
        .select("id,objective,objective_type,sort_order")
        .eq("concept_id", concept.id)
        .order("sort_order"),
      supabase
        .from("academic_content_blocks")
        .select(
          "id,block_type,title,body,academic_level,rigor_level,estimated_reading_minutes,learning_purpose,audience_note,prerequisites_note,lifecycle_status,sort_order,source_note,reviewed_at,review_notes",
        )
        .eq("concept_id", concept.id)
        .order("sort_order"),
      supabase
        .from("academic_concept_relations")
        .select(
          "id,source_concept_id,target_concept_id,relation_type,note",
        )
        .or(
          `source_concept_id.eq.${concept.id},target_concept_id.eq.${concept.id}`,
        ),

      supabase
        .from("academic_content_review_events")
        .select(
          "id,event_type,from_status,to_status,reviewer_email,note,created_at,title_snapshot",
        )
        .eq("concept_id", concept.id)
        .order("created_at", { ascending: false })
        .limit(100),
    ]);

  if (objectiveResult.error) {
    throw new Error(objectiveResult.error.message);
  }

  if (contentResult.error) {
    throw new Error(contentResult.error.message);
  }

  if (relationResult.error) {
    throw new Error(relationResult.error.message);
  }

  if (reviewHistoryResult.error) {
    throw new Error(reviewHistoryResult.error.message);
  }

  const objectives = (objectiveResult.data || []) as Objective[];
  const blocks = (contentResult.data || []) as ContentBlock[];

  const scholarlyBlocks = blocks.filter(
    (block) => block.academic_level !== "general",
  );

  const legacyBlocks = blocks.filter(
    (block) => block.academic_level === "general",
  );

  const primaryBlocks =
    scholarlyBlocks.length > 0
      ? scholarlyBlocks
      : legacyBlocks;
  const relations = (relationResult.data || []) as Relation[];
  const reviewEvents =
    (reviewHistoryResult.data || []) as ReviewEvent[];

  const relatedIds = Array.from(
    new Set(
      relations.flatMap((relation) => [
        relation.source_concept_id,
        relation.target_concept_id,
      ]),
    ),
  ).filter((id) => id !== concept.id);

  let relatedConcepts: RelatedConcept[] = [];

  if (relatedIds.length) {
    const { data, error } = await supabase
      .from("academic_concepts")
      .select("id,name,slug")
      .in("id", relatedIds);

    if (error) throw new Error(error.message);

    relatedConcepts = (data || []) as RelatedConcept[];
  }

  const relatedById = new Map(
    relatedConcepts.map((item) => [item.id, item]),
  );

  const draftBlocks = blocks.filter(
    (block) => block.lifecycle_status === "draft",
  ).length;

  return (
    <div className="admin-page">
      <div className={styles.breadcrumbs}>
        <Link href="/admin/academic-knowledge">Academic Knowledge</Link>
        <span>›</span>
        <span>{subject.name}</span>
        <span>›</span>
        <span>{domain.name}</span>
        <span>›</span>
        <span>{topic.name}</span>
      </div>

      <header className="admin-page-head">
        <div>
          <span className="admin-eyebrow">Canonical concept</span>
          <h1>{concept.name}</h1>

          {concept.summary ? (
            <AcademicMarkdown
              content={concept.summary}
            />
          ) : null}
        </div>

        <Link
          href="/admin/academic-knowledge"
          className="admin-secondary-button"
        >
          ← Knowledge map
        </Link>
      </header>

      {firstParam(query.saved) ? (
        <div className="admin-alert success">
          Academic content block saved.
        </div>
      ) : null}

      {firstParam(query.status) ? (
        <div className="admin-alert success">
          Academic lifecycle updated to{" "}
          <strong>{firstParam(query.status)}</strong>.
        </div>
      ) : null}

      {firstParam(query.error) ? (
        <div className="admin-alert error">
          {firstParam(query.error)}
        </div>
      ) : null}

      <section className="admin-metrics admin-metrics-4">
        <div>
          <span>Lifecycle</span>
          <strong>{concept.lifecycle_status}</strong>
          <small>concept record</small>
        </div>

        <div>
          <span>Difficulty</span>
          <strong>
            {concept.difficulty ? `${concept.difficulty}/5` : "—"}
          </strong>
          <small>canonical estimate</small>
        </div>

        <div>
          <span>Learning time</span>
          <strong>
            {concept.estimated_learning_minutes
              ? `${concept.estimated_learning_minutes} min`
              : "—"}
          </strong>
          <small>estimated</small>
        </div>

        <div>
          <span>Draft blocks</span>
          <strong>{draftBlocks}</strong>
          <small>{blocks.length} total content blocks</small>
        </div>
      </section>

      <section className={styles.detailGrid}>
        <article className="admin-panel admin-detail-card">
          <div className="admin-card-head">
            <div>
              <span className="admin-eyebrow">Learning design</span>
              <h2>Learning objectives</h2>
            </div>

            <span>{objectives.length}</span>
          </div>

          {objectives.length ? (
            <div className={styles.objectiveList}>
              {objectives.map((objective) => (
                <div key={objective.id} className={styles.objective}>
                  <span>{label(objective.objective_type)}</span>
                  <AcademicMarkdown
                    content={objective.objective}
                  />
                </div>
              ))}
            </div>
          ) : (
            <div className="admin-empty">
              No learning objectives have been added yet.
            </div>
          )}
        </article>

        <article className="admin-panel admin-detail-card">
          <div className="admin-card-head">
            <div>
              <span className="admin-eyebrow">Knowledge graph</span>
              <h2>Concept relationships</h2>
            </div>

            <span>{relations.length}</span>
          </div>

          {relations.length ? (
            <div className={styles.relationList}>
              {relations.map((relation) => {
                const outgoing =
                  relation.source_concept_id === concept.id;

                const relatedId = outgoing
                  ? relation.target_concept_id
                  : relation.source_concept_id;

                const related = relatedById.get(relatedId);

                return (
                  <div key={relation.id} className={styles.relation}>
                    <span>
                      {outgoing ? "Outgoing" : "Incoming"}
                    </span>

                    <div>
                      <strong>{label(relation.relation_type)}</strong>
                      <p>{related?.name || "Related concept"}</p>

                      {relation.note ? (
                        <AcademicMarkdown
                            content={relation.note}
                          />
                      ) : null}
                    </div>
                  </div>
                );
              })}
            </div>
          ) : (
            <div className="admin-empty">
              No graph relationships have been recorded yet.
            </div>
          )}
        </article>
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">Academic review</span>
            <h2>Teaching content</h2>
          </div>

          <span>
            {blocks.length} block{blocks.length === 1 ? "" : "s"}
          </span>
        </div>

        {blocks.length ? (
          <div className={styles.blockList}>
            {primaryBlocks.map((block) => (
              <article key={block.id} className={styles.block}>
                <div className={styles.blockHead}>
                  <div>
                    <span className={styles.blockType}>
                      {label(block.block_type)}
                    </span>

                    <h3>{block.title || label(block.block_type)}</h3>
                  </div>

                  <span
                    className={`${styles.lifecycle} ${
                      block.lifecycle_status === "draft"
                        ? styles.draft
                        : ""
                    }`}
                  >
                    {block.lifecycle_status}
                  </span>
                </div>

                <div className={styles.scholarlyMeta}>
                  <span>
                    Level: <strong>{label(block.academic_level)}</strong>
                  </span>

                  <span>
                    Rigor:{" "}
                    <strong>
                      {block.rigor_level
                        ? `${block.rigor_level}/5`
                        : "Not classified"}
                    </strong>
                  </span>

                  <span>
                    Reading:{" "}
                    <strong>
                      {block.estimated_reading_minutes
                        ? `${block.estimated_reading_minutes} min`
                        : "Not estimated"}
                    </strong>
                  </span>
                </div>

                <AcademicMarkdown
                  content={block.body}
                  className={styles.blockBody}
                />

                {block.learning_purpose ? (
                  <div className={styles.scholarlyNote}>
                    <strong>Learning purpose</strong>
                    <AcademicMarkdown
                      content={block.learning_purpose}
                    />
                  </div>
                ) : null}

                {block.audience_note ? (
                  <div className={styles.scholarlyNote}>
                    <strong>Audience</strong>
                    <AcademicMarkdown
                      content={block.audience_note}
                    />
                  </div>
                ) : null}

                {block.prerequisites_note ? (
                  <div className={styles.scholarlyNote}>
                    <strong>Prerequisites</strong>
                    <AcademicMarkdown
                      content={block.prerequisites_note}
                    />
                  </div>
                ) : null}

                {block.source_note ? (
                  <div className={styles.sourceNote}>
                    <strong>Provenance</strong>
                    <AcademicMarkdown
                      content={block.source_note}
                    />
                  </div>
                ) : null}

                {block.review_notes ? (
                  <div className={styles.reviewNote}>
                    <strong>Review notes</strong>
                    <AcademicMarkdown
                      content={block.review_notes}
                    />
                  </div>
                ) : null}

                <details className={styles.reviewEditor}>
                  <summary>Edit & review</summary>

                  <form
                    action={updateAcademicContentBlock}
                    className={styles.reviewForm}
                  >
                    <input
                      type="hidden"
                      name="blockId"
                      value={block.id}
                    />

                    <input
                      type="hidden"
                      name="conceptId"
                      value={concept.id}
                    />

                    <div className={styles.scholarlyGrid}>
                      <label>
                        <span>Content type</span>
                        <select
                          name="blockType"
                          defaultValue={block.block_type}
                          required
                        >
                          {contentBlockTypes.map((type) => (
                            <option key={type} value={type}>
                              {label(type)}
                            </option>
                          ))}
                        </select>
                      </label>

                      <label>
                        <span>Academic level</span>
                        <select
                          name="academicLevel"
                          defaultValue={block.academic_level}
                          required
                        >
                          {academicLevels.map((level) => (
                            <option key={level} value={level}>
                              {label(level)}
                            </option>
                          ))}
                        </select>
                      </label>

                      <label>
                        <span>Rigor level</span>
                        <select
                          name="rigorLevel"
                          defaultValue={
                            block.rigor_level?.toString() || ""
                          }
                        >
                          <option value="">Not classified</option>
                          <option value="1">1 — introductory</option>
                          <option value="2">2 — developing</option>
                          <option value="3">3 — rigorous</option>
                          <option value="4">4 — advanced</option>
                          <option value="5">5 — research depth</option>
                        </select>
                      </label>

                      <label>
                        <span>Reading time</span>
                        <input
                          name="estimatedReadingMinutes"
                          type="number"
                          min="1"
                          step="1"
                          defaultValue={
                            block.estimated_reading_minutes || ""
                          }
                          placeholder="Minutes"
                        />
                      </label>
                    </div>

                    <label>
                      <span>Title</span>
                      <input
                        name="title"
                        defaultValue={block.title || ""}
                      />
                    </label>

                    <label>
                      <span>Learning purpose</span>
                      <textarea
                        name="learningPurpose"
                        rows={3}
                        defaultValue={block.learning_purpose || ""}
                        placeholder="What should this block help the learner understand, derive, practise or connect?"
                      />
                    </label>

                    <label>
                      <span>Intended audience</span>
                      <textarea
                        name="audienceNote"
                        rows={3}
                        defaultValue={block.audience_note || ""}
                        placeholder="Expected learner background, maturity or course level."
                      />
                    </label>

                    <label>
                      <span>Prerequisite guidance</span>
                      <textarea
                        name="prerequisitesNote"
                        rows={3}
                        defaultValue={
                          block.prerequisites_note || ""
                        }
                        placeholder="Knowledge learners should already have before studying this treatment."
                      />
                    </label>

                    <label>
                      <span>Academic content</span>
                      <textarea
                        name="body"
                        rows={18}
                        defaultValue={block.body}
                        required
                      />

                      <small className={styles.mathAuthoringHint}>
                        Supports Markdown and LaTeX mathematics.
                        Use $...$ for inline mathematics and
                        $$...$$ for centred display equations.
                        Multi-line derivations can use
                        \\begin{"{"}aligned{"}"} ...
                        \\end{"{"}aligned{"}"} inside a
                        display-math block.
                      </small>
                    </label>

                    <label>
                      <span>Provenance / source note</span>
                      <textarea
                        name="sourceNote"
                        rows={3}
                        defaultValue={block.source_note || ""}
                        placeholder="Source context, verification notes, derivation provenance or authorship notes."
                      />
                    </label>

                    <label>
                      <span>Reviewer notes</span>
                      <textarea
                        name="reviewNotes"
                        rows={4}
                        defaultValue={block.review_notes || ""}
                        placeholder="Corrections, source checks, methodological notes…"
                      />
                    </label>

                    {block.lifecycle_status === "published" ||
                    block.lifecycle_status === "archived" ? (
                      <div className={styles.editorWarning}>
                        This block is {block.lifecycle_status}. Return it
                        to an editable lifecycle state before changing
                        scholarly content.
                      </div>
                    ) : null}

                    <button
                      type="submit"
                      className="admin-primary-button"
                      disabled={
                        block.lifecycle_status === "published" ||
                        block.lifecycle_status === "archived"
                      }
                    >
                      Save scholarly content
                    </button>
                  </form>

                  <div className={styles.lifecycleActions}>
                    <strong>Lifecycle</strong>

                    <div className={styles.lifecycleButtons}>
                      {block.lifecycle_status === "draft" ? (
                        <form
                          action={transitionAcademicContentBlock}
                        >
                          <input
                            type="hidden"
                            name="blockId"
                            value={block.id}
                          />
                          <input
                            type="hidden"
                            name="conceptId"
                            value={concept.id}
                          />
                          <input
                            type="hidden"
                            name="nextStatus"
                            value="review"
                          />
                          <button
                            type="submit"
                            className="admin-secondary-button"
                          >
                            Send to review
                          </button>
                        </form>
                      ) : null}

                      {block.lifecycle_status === "review" ? (
                        <>
                          <form
                            action={transitionAcademicContentBlock}
                          >
                            <input
                              type="hidden"
                              name="blockId"
                              value={block.id}
                            />
                            <input
                              type="hidden"
                              name="conceptId"
                              value={concept.id}
                            />
                            <input
                              type="hidden"
                              name="nextStatus"
                              value="draft"
                            />
                            <button
                              type="submit"
                              className="admin-secondary-button"
                            >
                              Return to draft
                            </button>
                          </form>

                          <form
                            action={transitionAcademicContentBlock}
                          >
                            <input
                              type="hidden"
                              name="blockId"
                              value={block.id}
                            />
                            <input
                              type="hidden"
                              name="conceptId"
                              value={concept.id}
                            />
                            <input
                              type="hidden"
                              name="nextStatus"
                              value="approved"
                            />
                            <button
                              type="submit"
                              className="admin-primary-button"
                            >
                              Approve
                            </button>
                          </form>
                        </>
                      ) : null}

                      {block.lifecycle_status === "approved" ? (
                        <>
                          <form
                            action={transitionAcademicContentBlock}
                          >
                            <input
                              type="hidden"
                              name="blockId"
                              value={block.id}
                            />
                            <input
                              type="hidden"
                              name="conceptId"
                              value={concept.id}
                            />
                            <input
                              type="hidden"
                              name="nextStatus"
                              value="review"
                            />
                            <button
                              type="submit"
                              className="admin-secondary-button"
                            >
                              Return to review
                            </button>
                          </form>

                          <form
                            action={transitionAcademicContentBlock}
                          >
                            <input
                              type="hidden"
                              name="blockId"
                              value={block.id}
                            />
                            <input
                              type="hidden"
                              name="conceptId"
                              value={concept.id}
                            />
                            <input
                              type="hidden"
                              name="nextStatus"
                              value="published"
                            />
                            <button
                              type="submit"
                              className="admin-primary-button"
                            >
                              Publish
                            </button>
                          </form>
                        </>
                      ) : null}

                      {block.lifecycle_status === "published" ? (
                        <form
                          action={transitionAcademicContentBlock}
                        >
                          <input
                            type="hidden"
                            name="blockId"
                            value={block.id}
                          />
                          <input
                            type="hidden"
                            name="conceptId"
                            value={concept.id}
                          />
                          <input
                            type="hidden"
                            name="nextStatus"
                            value="approved"
                          />
                          <button
                            type="submit"
                            className="admin-secondary-button"
                          >
                            Unpublish
                          </button>
                        </form>
                      ) : null}
                    </div>

                    <small>
                      Required sequence: draft → review →
                      approved → published.
                    </small>
                  </div>
                </details>
              </article>
            ))}
          </div>
        ) : (
          <div className="admin-empty">
            This concept does not yet have teaching content.
          </div>
        )}
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">Audit trail</span>
            {scholarlyBlocks.length > 0 && legacyBlocks.length > 0 ? (
        <section className={styles.legacySection}>
          <details>
            <summary>
              Legacy general material ({legacyBlocks.length})
            </summary>

            <p className={styles.legacyIntro}>
              Earlier general-purpose blocks are preserved for
              provenance and editorial reference. The scholarly
              level-specific treatments above are the primary
              academic lesson.
            </p>

            <div className={styles.legacyList}>
              {legacyBlocks.map((block) => (
                <article
                  key={block.id}
                  className={styles.legacyBlock}
                >
                  <div className={styles.legacyHeader}>
                    <strong>
                      {block.title || label(block.block_type)}
                    </strong>

                    <span>
                      {label(block.block_type)}
                    </span>
                  </div>

                  <AcademicMarkdown
                    content={block.body}
                    className={styles.blockBody}
                  />
                </article>
              ))}
            </div>
          </details>
        </section>
      ) : null}

      <h2>Review history</h2>
          </div>

          <span>
            {reviewEvents.length} event
            {reviewEvents.length === 1 ? "" : "s"}
          </span>
        </div>

        {reviewEvents.length ? (
          <div className={styles.historyList}>
            {reviewEvents.map((event) => (
              <article
                key={event.id}
                className={styles.historyEvent}
              >
                <div className={styles.historyMarker} />

                <div className={styles.historyContent}>
                  <div className={styles.historyHead}>
                    <div>
                      <strong>{label(event.event_type)}</strong>

                      {event.from_status || event.to_status ? (
                        <span>
                          {event.from_status || "—"}
                          {" → "}
                          {event.to_status || "—"}
                        </span>
                      ) : null}
                    </div>

                    <time dateTime={event.created_at}>
                      {eventDate(event.created_at)}
                    </time>
                  </div>

                  <div className={styles.historyMeta}>
                    <span>
                      Reviewer:{" "}
                      <strong>
                        {event.reviewer_email ||
                          "Legacy / unattributed"}
                      </strong>
                    </span>

                    {event.title_snapshot ? (
                      <span>
                        Block: {event.title_snapshot}
                      </span>
                    ) : null}
                  </div>

                  {event.note ? (
                    <p className={styles.historyNote}>
                      {event.note}
                    </p>
                  ) : null}
                </div>
              </article>
            ))}
          </div>
        ) : (
          <div className="admin-empty">
            No structured review events have been recorded yet.
          </div>
        )}
      </section>

      <section className="admin-panel admin-detail-card">
        <div className="admin-card-head">
          <div>
            <span className="admin-eyebrow">Review controls</span>
            <h2>Academic governance</h2>
          </div>
        </div>

        <p className="admin-muted">
          Academic content follows a controlled review lifecycle:
          draft → review → approved → published. Server-side guards
          reject lifecycle jumps, including direct draft-to-published
          changes.
        </p>
      </section>
    </div>
  );
}
