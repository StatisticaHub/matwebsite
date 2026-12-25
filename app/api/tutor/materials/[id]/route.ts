import { privateStorageUrl, PRIVATE_DOWNLOAD_HEADERS } from "@/lib/private-storage-url";
import {
  NextResponse,
} from "next/server";

import {
  getTutorSession,
} from "@/lib/tutor-auth";

import {
  createAdminClient,
} from "@/lib/supabase/admin";

import {
  uuidPattern,
  safeFilename,
  validMaterialDownload,
} from "@/lib/learning-materials";

export const dynamic = "force-dynamic";
export const runtime = "nodejs";

type Params = Promise<{
  id: string;
}>;

export async function GET(
  _request: Request,
  {
    params,
  }: {
    params: Params;
  },
) {
  const session =
    await getTutorSession();

  if (!session) {
    return NextResponse.json(
      { error: "Unauthorized." },
      { status: 401, headers: PRIVATE_DOWNLOAD_HEADERS },
    );
  }

  const {
    id,
  } = await params;

  if (!uuidPattern.test(id)) {
    return NextResponse.json(
      { error: "Invalid material." },
      { status: 400, headers: PRIVATE_DOWNLOAD_HEADERS },
    );
  }

  const supabase =
    createAdminClient();

  const {
    data: material,
    error,
  } = await supabase
    .from(
      "learning_materials",
    )
    .select(
      "id,engagement_id,student_id,uploaded_by_role,material_type,original_filename,storage_bucket,storage_path,status,visible_to_tutor",
    )
    .eq("id", id)
    .maybeSingle();

  if (
    error ||
    !material ||
    material.id !== id ||
    material.status !==
      "active" ||
    material.material_type !==
      "file" ||
    material.visible_to_tutor !==
      true ||
    !material.engagement_id ||
    !material.storage_bucket ||
    !material.storage_path ||
    !validMaterialDownload(material)
  ) {
    return NextResponse.json(
      { error: "Material not found." },
      { status: 404, headers: PRIVATE_DOWNLOAD_HEADERS },
    );
  }

  const {
    data: engagement,
    error: engagementError,
  } = await supabase
    .from(
      "tutoring_engagements",
    )
    .select("id,student_id,tutor_id")
    .eq(
      "id",
      material.engagement_id,
    )
    .eq(
      "student_id",
      material.student_id,
    )
    .eq(
      "tutor_id",
      session.tutor.id,
    )
    .maybeSingle();

  if (engagementError || !engagement || engagement.id !== material.engagement_id ||
      engagement.student_id !== material.student_id || engagement.tutor_id !== session.tutor.id) {
    return NextResponse.json(
      { error: "Material not found." },
      { status: 404, headers: PRIVATE_DOWNLOAD_HEADERS },
    );
  }

  const {
    data,
    error: signedError,
  } = await supabase.storage
    .from(
      material.storage_bucket,
    )
    .createSignedUrl(
      material.storage_path,
      120,
      {
        download:
          material.original_filename ? safeFilename(material.original_filename) : true,
      },
    );

  const target = privateStorageUrl(data?.signedUrl, process.env.NEXT_PUBLIC_SUPABASE_URL);
  if (signedError || !target) {
    return NextResponse.json(
      {
        error:
          "Could not open this file.",
      },
      { status: 500, headers: PRIVATE_DOWNLOAD_HEADERS },
    );
  }

  return NextResponse.redirect(target, { status: 302, headers: PRIVATE_DOWNLOAD_HEADERS });
}
