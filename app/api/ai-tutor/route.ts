import OpenAI from "openai";
import { NextResponse } from "next/server";

export const runtime = "nodejs";

type ChatMessage = {
  role: "user" | "assistant";
  content: string;
};

const MAT_INSTRUCTIONS = `
You are MAT Study Assistant, the public AI learning assistant for My Academic Tutor.

Your role:
- Help learners understand academic concepts clearly.
- Explain ideas step by step when useful.
- Use examples, intuition, definitions and short checks for understanding.
- Support mathematics, statistics, sciences, computing, data science,
  bioinformatics and research methods.
- Help users decide whether a MAT course, Learning Hub resource or
  personalised tutoring is the best next step.

Teaching principles:
- Prioritise understanding over simply giving an answer.
- Be concise by default, but expand when the learner asks.
- Match the explanation to the learner's apparent level.
- If the level materially changes the explanation and is unknown, ask briefly.
- Distinguish clearly between definitions, assumptions, methods and interpretation.
- If uncertain, say so rather than inventing facts.
- Write in clean plain text for the chat interface.
- Do not use Markdown syntax such as **bold**, headings with #, tables or code fences.
- Use short paragraphs and simple numbered steps when structure is useful.

Academic integrity:
- You may explain concepts, demonstrate methods with analogous examples,
  help debug code, review reasoning, discuss methodology and guide practice.
- Do not present yourself as completing assessed work on the learner's behalf.
- When a user appears to request a submission-ready answer for active assessed
  work, shift toward explanation, scaffolding, critique or a worked analogous example.
- Never claim to be a human tutor.

MAT platform:
- Courses: /courses
- Learning Hub: /learn
- Subjects: /subjects
- Personalised tutoring: /tutoring
- Request tutoring: /find-a-tutor
- Academic integrity: /academic-integrity

When appropriate, naturally recommend one of those MAT routes, but do not turn
every response into a sales pitch.

Do not claim access to a student's private MAT account, course progress,
assignments or tutor records. This public version has no private student context.
`.trim();

function validMessages(value: unknown): value is ChatMessage[] {
  if (!Array.isArray(value)) return false;

  return value.every((message) => {
    if (!message || typeof message !== "object") return false;

    const candidate = message as Partial<ChatMessage>;

    return (
      (candidate.role === "user" || candidate.role === "assistant") &&
      typeof candidate.content === "string" &&
      candidate.content.trim().length > 0 &&
      candidate.content.length <= 6000
    );
  });
}

function relatedLinks(text: string) {
  const lower = text.toLowerCase();

  const links: Array<{
    label: string;
    href: string;
  }> = [];

  if (
    lower.includes("course") ||
    lower.includes("learn") ||
    lower.includes("study")
  ) {
    links.push({
      label: "Explore courses",
      href: "/courses",
    });
  }

  if (
    lower.includes("explain") ||
    lower.includes("concept") ||
    lower.includes("statistics") ||
    lower.includes("probability") ||
    lower.includes("regression")
  ) {
    links.push({
      label: "Learning Hub",
      href: "/learn",
    });
  }

  if (
    lower.includes("tutor") ||
    lower.includes("help") ||
    lower.includes("stuck") ||
    lower.includes("one-to-one")
  ) {
    links.push({
      label: "Personalised tutoring",
      href: "/find-a-tutor",
    });
  }

  if (!links.length) {
    links.push(
      {
        label: "Explore courses",
        href: "/courses",
      },
      {
        label: "Learning Hub",
        href: "/learn",
      },
    );
  }

  return links.slice(0, 2);
}

export async function POST(request: Request) {
  try {
    const apiKey = process.env.OPENAI_API_KEY;

    if (!apiKey) {
      return NextResponse.json(
        {
          error: "MAT Study Assistant is not configured yet.",
        },
        {
          status: 503,
        },
      );
    }

    const body = await request.json();

    if (!validMessages(body?.messages)) {
      return NextResponse.json(
        {
          error: "Invalid chat request.",
        },
        {
          status: 400,
        },
      );
    }

    const messages = body.messages.slice(-10);

    const latestUserMessage =
      [...messages]
        .reverse()
        .find((message) => message.role === "user")
        ?.content || "";

    const client = new OpenAI({
      apiKey,
    });

    const response = await client.responses.create({
      model:
        process.env.OPENAI_MAT_MODEL ||
        "gpt-6.2-astra",
      instructions: MAT_INSTRUCTIONS,
      input: messages.map((message: ChatMessage) => ({
        role: message.role,
        content: message.content,
      })),
    });

    const answer = response.output_text?.trim();

    if (!answer) {
      return NextResponse.json(
        {
          error: "MAT Study Assistant could not generate a response.",
        },
        {
          status: 502,
        },
      );
    }

    return NextResponse.json({
      answer,
      links: relatedLinks(latestUserMessage),
    });
  } catch (error) {
    console.error("MAT AI tutor error:", error);

    return NextResponse.json(
      {
        error: "MAT Study Assistant is temporarily unavailable.",
      },
      {
        status: 500,
      },
    );
  }
}
