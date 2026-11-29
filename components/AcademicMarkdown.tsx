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

export default function AcademicMarkdown({
  content,
  className,
}: AcademicMarkdownProps) {
  const classes = [styles.root, className]
    .filter(Boolean)
    .join(" ");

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
            },
          ],
        ]}
      >
        {content}
      </ReactMarkdown>
    </div>
  );
}
