import { formatAcademicDisplayMath } from "@/lib/mat-academic-format";
import "katex/dist/katex.min.css";
import ReactMarkdown from "react-markdown";
import rehypeKatex from "rehype-katex";
import remarkBreaks from "remark-breaks";
import remarkGfm from "remark-gfm";
import remarkMath from "remark-math";

import styles from "./AcademicMarkdown.module.css";

type AcademicMarkdownProps = {
  content: string;
  className?: string;
};


/**
 * Remove legacy LaTeX \boxed{...} wrappers while preserving the
 * complete mathematical expression inside them.
 *
 * Some historical MAT scholarly content uses \boxed extensively.
 * In browser/PDF rendering these KaTeX boxes can fragment into
 * isolated vertical rules. The box is presentation-only, so the
 * mathematical content is preserved without the wrapper.
 */
function removeBoxedWrappers(content: string) {
  let output = "";
  let index = 0;

  while (index < content.length) {
    const start = content.indexOf("\\boxed{", index);

    if (start === -1) {
      output += content.slice(index);
      break;
    }

    output += content.slice(index, start);

    let cursor = start + "\\boxed{".length;
    let depth = 1;
    const innerStart = cursor;

    while (cursor < content.length && depth > 0) {
      if (content[cursor] === "{") {
        depth += 1;
      } else if (content[cursor] === "}") {
        depth -= 1;
      }

      cursor += 1;
    }

    /*
     * If malformed legacy content contains an unmatched brace,
     * preserve the original text rather than corrupting mathematics.
     */
    if (depth !== 0) {
      output += content.slice(start);
      break;
    }

    output += content.slice(innerStart, cursor - 1);
    index = cursor;
  }

  return output;
}

/**
 * MAT academic content exists in two valid mathematical styles:
 *
 *   \( ... \)     inline LaTeX
 *   \[ ... \]     display LaTeX
 *
 * and
 *
 *   $ ... $       inline Markdown math
 *   $$ ... $$     display Markdown math
 *
 * remark-math parses the dollar-delimited forms reliably.
 *
 * We therefore normalise the LaTeX delimiters before ReactMarkdown
 * receives the content.
 *
 * IMPORTANT:
 * - mathematical commands inside the expressions are left untouched;
 * - existing $ / $$ mathematics is left untouched;
 * - fenced code and inline code are protected from conversion.
 */
function normalizeAcademicMath(content: string) {
  const protectedChunks: string[] = [];

  /*
   * Protect code first.
   *
   * This prevents examples such as:
   *
   *   `\(\mu\)`
   *
   * or fenced R / Python / LaTeX blocks from becoming mathematics.
   */
  const protectedContent = content.replace(
    /```[\s\S]*?```|~~~[\s\S]*?~~~|`[^`\n]*`/g,
    (chunk) => {
      const token = `@@MAT_PROTECTED_CODE_${protectedChunks.length}@@`;

      protectedChunks.push(chunk);

      return token;
    },
  );

  /*
   * Convert display LaTeX:
   *
   *   \[
   *   ...
   *   \]
   *
   * into:
   *
   *   $$
   *   ...
   *   $$
   */
  let normalized = protectedContent.replace(
    /(^|[^\\])\\\[([\s\S]*?)\\\]/g,
    (_match, prefix: string, math: string) => {
      return `${prefix}\n\n$$\n${math.trim()}\n$$\n\n`;
    },
  );

  /*
   * Convert inline LaTeX:
   *
   *   \( ... \)
   *
   * into:
   *
   *   $ ... $
   */
  normalized = normalized.replace(
    /(^|[^\\])\\\(([\s\S]*?)\\\)/g,
    (_match, prefix: string, math: string) => {
      return `${prefix}$${math.trim()}$`;
    },
  );

  /*
   * Restore literal code.
   */
  return normalized.replace(
    /@@MAT_PROTECTED_CODE_(\d+)@@/g,
    (_match, index: string) => {
      return protectedChunks[Number(index)] ?? _match;
    },
  );
}

export default function AcademicMarkdown({
  content,
  className,
}: AcademicMarkdownProps) {
  const classes = [styles.root, className]
    .filter(Boolean)
    .join(" ");

  const normalizedContent =
    normalizeAcademicMath(
      removeBoxedWrappers(content),
    );

  return (
    <div className={`${classes} mat-academic-prose`}>
      <ReactMarkdown
        skipHtml
        remarkPlugins={[
          remarkMath,
          remarkGfm,
          remarkBreaks,
        ]}
        rehypePlugins={[
          [
            rehypeKatex,
            {
              throwOnError: false,
              strict: false,
              output: "htmlAndMathml",
            },
          ],
        ]}
      >
        {formatAcademicDisplayMath(normalizedContent)}
      </ReactMarkdown>
    </div>
  );
}
