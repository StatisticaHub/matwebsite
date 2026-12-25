import { privateStorageUrl } from "@/lib/private-storage-url";
import { readApiJson, invalidApiJson } from "@/lib/api-request-security";
import {
  NextRequest,
  NextResponse,
} from "next/server";

import {
  getTutorSession,
} from "@/lib/tutor-auth";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  LEARNING_MATERIAL_BUCKET,
  cleanText,
  materialPathBelongsTo,
  materialStoragePath,
  safeFilename,
  sameOrigin,
  splitStoragePath,
  uuidPattern,
  validCategory,
  validateLearningFile,
  verifiedLearningFile,
  inspectStoredFilePrefix,
} from "@/lib/learning-materials";

export const dynamic = "force-dynamic";
export const runtime = "nodejs";

type UploadBody = {
  studentId?: string;
  engagementId?: string;
  weekId?: string | null;
  sessionId?: string | null;

  filename?: string;
  mimeType?: string;
  sizeBytes?: number;

  title?: string;
  description?: string;
  category?: string;

  storagePath?: string;
};

async function validateTutorAccess(input: {
  tutorId: string;
  studentId: string;
  engagementId: string;
  weekId?: string | null;
  sessionId?: string | null;
}) {
  const supabase =
    createAdminClient();

  const {
    data: engagement,
    error,
  } = await supabase
    .from("tutoring_engagements")
    .select("id,student_id,tutor_id")
    .eq("id", input.engagementId)
    .eq("student_id", input.studentId)
    .eq("tutor_id", input.tutorId)
    .maybeSingle();

  if (error || !engagement) {
    return false;
  }

  if (input.weekId) {
    const {
      data: week,
      error: weekError,
    } = await supabase
      .from("tutoring_weeks")
      .select("id")
      .eq("id", input.weekId)
      .eq("engagement_id", input.engagementId)
      .maybeSingle();

    if (weekError || !week) {
      return false;
    }
  }

  if (input.sessionId) {
    const {
      data: session,
      error: sessionError,
    } = await supabase
      .from("tutoring_sessions")
      .select("id,week_id")
      .eq("id", input.sessionId)
      .eq(
        "engagement_id",
        input.engagementId,
      )
      .eq(
        "tutor_id",
        input.tutorId,
      )
      .maybeSingle();

    if (
      sessionError ||
      !session
    ) {
      return false;
    }

    if (
      input.weekId &&
      session.week_id !== input.weekId
    ) {
      return false;
    }
  }

  return true;
}

export async function POST(
  request: NextRequest,
) {
  if (!sameOrigin(request)) {
    return NextResponse.json(
      { error: "Invalid origin." },
      { status: 403 },
    );
  }

  if (
    Number(
      request.headers.get(
        "content-length",
      ) || 0,
    ) > 30_000
  ) {
    return NextResponse.json(
      { error: "Request too large." },
      { status: 413 },
    );
  }

  const session =
    await getTutorSession();

  if (!session) {
    return NextResponse.json(
      { error: "Unauthorized." },
      { status: 401 },
    );
  }

  let body: UploadBody;

  try {
    body = await readApiJson(request, 65536);
  } catch (error) {
    return invalidApiJson(error);
  }

  const studentId =
    cleanText(body.studentId, 100);

  const engagementId =
    cleanText(body.engagementId, 100);

  const weekId =
    cleanText(body.weekId, 100) ||
    null;

  const sessionId =
    cleanText(body.sessionId, 100) ||
    null;

  if (
    !uuidPattern.test(studentId) ||
    !uuidPattern.test(engagementId) ||
    (
      weekId &&
      !uuidPattern.test(weekId)
    ) ||
    (
      sessionId &&
      !uuidPattern.test(sessionId)
    )
  ) {
    return NextResponse.json(
      {
        error:
          "Invalid student, engagement or session.",
      },
      { status: 400 },
    );
  }

  const hasAccess =
    await validateTutorAccess({
      tutorId: session.tutor.id,
      studentId,
      engagementId,
      weekId,
      sessionId,
    });

  if (!hasAccess) {
    return NextResponse.json(
      { error: "Student workspace not found." },
      { status: 404 },
    );
  }

  const filename =
    safeFilename(body.filename);

  const mimeType =
    cleanText(
      body.mimeType,
      200,
    ) ||
    "application/octet-stream";

  const sizeBytes =
    Number(body.sizeBytes);

  const validationError =
    validateLearningFile({
      filename,
      mimeType,
      sizeBytes,
    });

  if (validationError) {
    return NextResponse.json(
      { error: validationError },
      { status: 400 },
    );
  }

  const path =
    materialStoragePath({
      studentId,
      engagementId,
      role: "tutor",
      filename,
    });

  const supabase =
    createAdminClient();

  const {
    data,
    error,
  } = await supabase.storage
    .from(
      LEARNING_MATERIAL_BUCKET,
    )
    .createSignedUploadUrl(
      path,
    );

  if (error || !data?.token) {
    console.error(
      "Could not create tutor material upload URL:",
      error,
    );

    return NextResponse.json(
      {
        error:
          "Could not prepare the file upload.",
      },
      { status: 500 },
    );
  }

  return NextResponse.json(
    {
      bucket:
        LEARNING_MATERIAL_BUCKET,
      path,
      token: data.token,
      filename,
    },
    {
      headers: {
        "Cache-Control":
          "private, no-store",
      },
    },
  );
}

export async function PUT(
  request: NextRequest,
) {
  if (!sameOrigin(request)) {
    return NextResponse.json(
      { error: "Invalid origin." },
      { status: 403 },
    );
  }

  const session =
    await getTutorSession();

  if (!session) {
    return NextResponse.json(
      { error: "Unauthorized." },
      { status: 401 },
    );
  }

  let body: UploadBody;

  try {
    body = await readApiJson(request, 65536);
  } catch (error) {
    return invalidApiJson(error);
  }

  const studentId =
    cleanText(body.studentId, 100);

  const engagementId =
    cleanText(body.engagementId, 100);

  const weekId =
    cleanText(body.weekId, 100) ||
    null;

  const sessionId =
    cleanText(body.sessionId, 100) ||
    null;

  const storagePath =
    cleanText(
      body.storagePath,
      1000,
    );

  if (
    !uuidPattern.test(studentId) ||
    !uuidPattern.test(engagementId) ||
    (
      weekId &&
      !uuidPattern.test(weekId)
    ) ||
    (
      sessionId &&
      !uuidPattern.test(sessionId)
    ) ||
    !storagePath
  ) {
    return NextResponse.json(
      { error: "Invalid material." },
      { status: 400 },
    );
  }

  const hasAccess =
    await validateTutorAccess({
      tutorId: session.tutor.id,
      studentId,
      engagementId,
      weekId,
      sessionId,
    });

  if (!hasAccess) {
    return NextResponse.json(
      { error: "Student workspace not found." },
      { status: 404 },
    );
  }

  if (
    !materialPathBelongsTo({
      path: storagePath,
      studentId,
      engagementId,
      role: "tutor",
    })
  ) {
    return NextResponse.json(
      { error: "Invalid file path." },
      { status: 400 },
    );
  }

  const filename =
    safeFilename(body.filename);

  const mimeType =
    cleanText(
      body.mimeType,
      200,
    ) ||
    "application/octet-stream";

  const sizeBytes =
    Number(body.sizeBytes);

  const validationError =
    validateLearningFile({
      filename,
      mimeType,
      sizeBytes,
    });

  if (validationError) {
    return NextResponse.json(
      { error: validationError },
      { status: 400 },
    );
  }

  const pathParts =
    splitStoragePath(
      storagePath,
    );

  if (!pathParts) {
    return NextResponse.json(
      { error: "Invalid file path." },
      { status: 400 },
    );
  }

  const supabase =
    createAdminClient();

  const {
    data: storageFiles,
    error: storageError,
  } = await supabase.storage
    .from(
      LEARNING_MATERIAL_BUCKET,
    )
    .list(
      pathParts.folder,
      {
        limit: 10,
        search:
          pathParts.filename,
      },
    );

  const uploaded = storageFiles?.find((item) => item.name === pathParts.filename);
  const verified = verifiedLearningFile({ metadata: uploaded?.metadata,
    filename, declaredSize: sizeBytes });

  if (storageError || !uploaded?.id || !verified ||
      pathParts.filename.slice(37) !== filename) {
    return NextResponse.json(
      {
        error:
          "The uploaded file could not be verified.",
      },
      { status: 400 },
    );
  }

  // Validate actual stored bytes before exposing the material to either party.
  const { data: inspection, error: inspectionError } = await supabase.storage
    .from(LEARNING_MATERIAL_BUCKET).createSignedUrl(storagePath, 60);
  const inspectionTarget = privateStorageUrl(inspection?.signedUrl, process.env.NEXT_PUBLIC_SUPABASE_URL);
  if (inspectionError || !inspectionTarget) {
    return NextResponse.json({ error: "File verification is temporarily unavailable." }, { status: 503 });
  }
  const contentCheck = await inspectStoredFilePrefix(inspectionTarget.href, filename, verified.sizeBytes);
  if (contentCheck !== "valid") {
    return NextResponse.json({ error: contentCheck === "invalid"
      ? "The uploaded file contents do not match the selected file format."
      : "File verification is temporarily unavailable. Please retry." },
      { status: contentCheck === "invalid" ? 400 : 503 });
  }

  const title =
    cleanText(
      body.title,
      200,
    ) ||
    filename;

  const description =
    cleanText(
      body.description,
      3000,
    ) ||
    null;

  const {
    data: material,
    error,
  } = await supabase
    .from(
      "learning_materials",
    )
    .insert({
      student_id:
        studentId,

      engagement_id:
        engagementId,

      week_id:
        weekId,

      session_id:
        sessionId,

      uploaded_by_role:
        "tutor",

      uploaded_by_tutor_id:
        session.tutor.id,

      created_by_user_id:
        session.user.id,

      portal_link_id:
        null,

      material_type:
        "file",

      category:
        validCategory(
          body.category,
        ),

      title,
      description,

      original_filename:
        filename,

      storage_bucket:
        LEARNING_MATERIAL_BUCKET,

      storage_path:
        storagePath,

      mime_type:
        verified.mimeType,

      size_bytes:
        verified.sizeBytes,

      visible_to_student:
        true,

      visible_to_tutor:
        true,

      status:
        "active",
    })
    .select(
      "id,title,category,original_filename,mime_type,size_bytes,created_at",
    )
    .single();

  if (error || !material) {
    console.error(
      "Could not record tutor material:",
      error,
    );

    return NextResponse.json(
      {
        error:
          "The file uploaded, but its learning record could not be created.",
      },
      { status: 500 },
    );
  }

  return NextResponse.json(
    {
      ok: true,
      material,
    },
    {
      headers: {
        "Cache-Control":
          "private, no-store",
      },
    },
  );
}
