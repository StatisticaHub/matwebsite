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

    if (depth !== 0) {
      output += content.slice(start);
      break;
    }

    output += content.slice(innerStart, cursor - 1);
    index = cursor;
  }

  return output;
}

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
        {removeBoxedWrappers(content)}
      </ReactMarkdown>
    </div>
  );
}
