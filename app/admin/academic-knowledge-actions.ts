"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { getAdminSession } from "@/lib/admin-auth";
import { createAdminClient } from "@/lib/supabase/admin";

const lifecycleStatuses = [
  "draft",
  "review",
  "approved",
  "published",
  "archived",
] as const;

type LifecycleStatus = (typeof lifecycleStatuses)[number];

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
] as const;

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
] as const;

function clean(value: FormDataEntryValue | null) {
  return typeof value === "string" ? value.trim() : "";
}

function optionalInteger(value: FormDataEntryValue | null) {
  const raw = clean(value);

  if (!raw) return null;

  const parsed = Number(raw);

  return Number.isInteger(parsed) ? parsed : Number.NaN;
}

async function requireAdmin() {
  const session = await getAdminSession();

  if (!session) {
    redirect("/admin/login");
  }

  return session;
}

function conceptUrl(conceptId: string) {
  return `/admin/academic-knowledge/${conceptId}`;
}

export async function updateAcademicContentBlock(formData: FormData) {
  const session = await requireAdmin();

  const blockId = clean(formData.get("blockId"));
  const conceptId = clean(formData.get("conceptId"));

  const blockType = clean(formData.get("blockType"));
  const title = clean(formData.get("title"));
  const body = clean(formData.get("body"));

  const academicLevel = clean(formData.get("academicLevel"));
  const rigorLevel = optionalInteger(formData.get("rigorLevel"));
  const estimatedReadingMinutes = optionalInteger(
    formData.get("estimatedReadingMinutes"),
  );

  const learningPurpose = clean(formData.get("learningPurpose"));
  const audienceNote = clean(formData.get("audienceNote"));
  const prerequisitesNote = clean(formData.get("prerequisitesNote"));

  const sourceNote = clean(formData.get("sourceNote"));
  const reviewNotes = clean(formData.get("reviewNotes"));

  const reviewerEmail = session.user.email?.trim() || "";

  if (!blockId || !conceptId || !body) {
    redirect(
      `${conceptUrl(conceptId)}?error=${encodeURIComponent(
        "Content block, concept and academic content are required.",
      )}`,
    );
  }

  if (
    !contentBlockTypes.includes(
      blockType as (typeof contentBlockTypes)[number],
    )
  ) {
    redirect(
      `${conceptUrl(conceptId)}?error=${encodeURIComponent(
        "Select a valid scholarly content type.",
      )}`,
    );
  }

  if (
    !academicLevels.includes(
      academicLevel as (typeof academicLevels)[number],
    )
  ) {
    redirect(
      `${conceptUrl(conceptId)}?error=${encodeURIComponent(
        "Select a valid academic level.",
      )}`,
    );
  }

  if (
    rigorLevel !== null &&
    (
      Number.isNaN(rigorLevel) ||
      rigorLevel < 1 ||
      rigorLevel > 5
    )
  ) {
    redirect(
      `${conceptUrl(conceptId)}?error=${encodeURIComponent(
        "Rigor level must be an integer from 1 to 5.",
      )}`,
    );
  }

  if (
    estimatedReadingMinutes !== null &&
    (
      Number.isNaN(estimatedReadingMinutes) ||
      estimatedReadingMinutes <= 0
    )
  ) {
    redirect(
      `${conceptUrl(conceptId)}?error=${encodeURIComponent(
        "Estimated reading time must be a positive whole number.",
      )}`,
    );
  }

  if (!reviewerEmail) {
    redirect(
      `${conceptUrl(conceptId)}?error=${encodeURIComponent(
        "Admin reviewer identity is unavailable.",
      )}`,
    );
  }

  const supabase = createAdminClient();

  const { error } = await supabase.rpc(
    "mat_update_scholarly_academic_content_block",
    {
      p_block_id: blockId,
      p_concept_id: conceptId,

      p_block_type: blockType,
      p_title: title,
      p_body: body,

      p_academic_level: academicLevel,
      p_rigor_level: rigorLevel,
      p_estimated_reading_minutes: estimatedReadingMinutes,

      p_learning_purpose: learningPurpose,
      p_audience_note: audienceNote,
      p_prerequisites_note: prerequisitesNote,

      p_source_note: sourceNote,
      p_review_notes: reviewNotes,

      p_reviewer_user_id: session.user.id || null,
      p_reviewer_email: reviewerEmail,
    },
  );

  if (error) {
    redirect(
      `${conceptUrl(conceptId)}?error=${encodeURIComponent(
        error.message,
      )}`,
    );
  }

  revalidatePath("/admin/academic-knowledge");
  revalidatePath(conceptUrl(conceptId));

  redirect(`${conceptUrl(conceptId)}?saved=1`);
}

export async function transitionAcademicContentBlock(
  formData: FormData,
) {
  const session = await requireAdmin();

  const blockId = clean(formData.get("blockId"));
  const conceptId = clean(formData.get("conceptId"));
  const nextStatus = clean(
    formData.get("nextStatus"),
  ) as LifecycleStatus;
  const reviewerEmail = session.user.email?.trim() || "";

  if (
    !blockId ||
    !conceptId ||
    !lifecycleStatuses.includes(nextStatus)
  ) {
    redirect(
      `${conceptUrl(conceptId)}?error=${encodeURIComponent(
        "Invalid academic review transition.",
      )}`,
    );
  }

  if (!reviewerEmail) {
    redirect(
      `${conceptUrl(conceptId)}?error=${encodeURIComponent(
        "Admin reviewer identity is unavailable.",
      )}`,
    );
  }

  const supabase = createAdminClient();

  const { error } = await supabase.rpc(
    "mat_transition_academic_content_block",
    {
      p_block_id: blockId,
      p_concept_id: conceptId,
      p_next_status: nextStatus,
      p_reviewer_user_id: session.user.id || null,
      p_reviewer_email: reviewerEmail,
      p_note: null,
    },
  );

  if (error) {
    redirect(
      `${conceptUrl(conceptId)}?error=${encodeURIComponent(
        error.message,
      )}`,
    );
  }

  revalidatePath("/admin/academic-knowledge");
  revalidatePath(conceptUrl(conceptId));

  redirect(
    `${conceptUrl(conceptId)}?status=${encodeURIComponent(
      nextStatus,
    )}`,
  );
}
