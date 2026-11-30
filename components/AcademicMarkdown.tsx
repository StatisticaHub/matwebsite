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
    normalizeAcademicMath(content);

  return (
    <div className={classes}>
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
        {normalizedContent}
      </ReactMarkdown>
    </div>
  );
}
