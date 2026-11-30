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
    const start = content.indexOf(
      "\\boxed{",
      index,
    );

    if (start === -1) {
      output += content.slice(index);
      break;
    }

    output += content.slice(
      index,
      start,
    );

    let cursor =
      start + "\\boxed{".length;

    let depth = 1;
    const innerStart = cursor;

    while (
      cursor < content.length &&
      depth > 0
    ) {
      if (
        content[cursor] === "{"
      ) {
        depth += 1;
      } else if (
        content[cursor] === "}"
      ) {
        depth -= 1;
      }

      cursor += 1;
    }

    if (depth !== 0) {
      output += content.slice(
        start,
      );
      break;
    }

    output += content.slice(
      innerStart,
      cursor - 1,
    );

    index = cursor;
  }

  return output;
}

const greek: Record<
  string,
  string
> = {
  α: "\\alpha",
  β: "\\beta",
  γ: "\\gamma",
  δ: "\\delta",
  ε: "\\varepsilon",
  θ: "\\theta",
  λ: "\\lambda",
  μ: "\\mu",
  ν: "\\nu",
  ξ: "\\xi",
  π: "\\pi",
  ρ: "\\rho",
  σ: "\\sigma",
  τ: "\\tau",
  φ: "\\phi",
  χ: "\\chi",
  ψ: "\\psi",
  ω: "\\omega",
  Φ: "\\Phi",
  Σ: "\\sum",
  Ω: "\\Omega",
};

function latexifyLegacyMath(
  raw: string,
) {
  let value = raw;

  // Combining marks commonly produced by copied
  // mathematical notation.
  value = value
    .replace(
      /([A-Za-z])\u0304/g,
      "\\bar{$1}",
    )
    .replace(
      /([A-Za-z])\u0302/g,
      "\\hat{$1}",
    );

  // Unicode mathematical operators.
  value = value
    .replaceAll("−", "-")
    .replaceAll("∩", "\\cap ")
    .replaceAll("∪", "\\cup ")
    .replaceAll("∈", "\\in ")
    .replaceAll("≤", "\\le ")
    .replaceAll("≥", "\\ge ")
    .replaceAll("≈", "\\approx ")
    .replaceAll("→", "\\to ")
    .replaceAll("×", "\\times ")
    .replaceAll("±", "\\pm ");

  // Unicode superscripts.
  value = value
    .replaceAll("⁰", "^{0}")
    .replaceAll("¹", "^{1}")
    .replaceAll("²", "^{2}")
    .replaceAll("³", "^{3}")
    .replaceAll("⁴", "^{4}")
    .replaceAll("⁵", "^{5}")
    .replaceAll("⁶", "^{6}")
    .replaceAll("⁷", "^{7}")
    .replaceAll("⁸", "^{8}")
    .replaceAll("⁹", "^{9}")
    .replaceAll("ᶜ", "^{c}");

  // e^(...) / 2^(-1/3) style legacy notation.
  value = value.replace(
    /([A-Za-z0-9)\]])\^\(([^)]+)\)/g,
    "$1^{$2}",
  );

  value = value.replace(
    /([A-Za-z0-9)\]])\^(-?[A-Za-z0-9.]+)/g,
    "$1^{$2}",
  );

  // Common roots.
  value = value.replace(
    /√\s*([A-Za-z0-9_]+)/g,
    "\\sqrt{$1}",
  );

  value = value.replace(
    /\bsqrt\(([^()]+)\)/g,
    "\\sqrt{$1}",
  );

  // Greek characters.
  value = value.replace(
    /[αβγδεθλμνξπρστφχψωΦΣΩ]/g,
    (character) =>
      greek[character] ||
      character,
  );

  // Statistical operators.
  value = value
    .replace(
      /\bVar(?=\s*[\(\[])/g,
      "\\operatorname{Var}",
    )
    .replace(
      /\bCov(?=\s*[\(\[])/g,
      "\\operatorname{Cov}",
    )
    .replace(
      /\bCorr(?=\s*[\(\[])/g,
      "\\operatorname{Corr}",
    );

  // Distribution names.
  value = value
    .replace(
      /\bN\s*\(/g,
      "\\mathcal{N}(",
    )
    .replace(
      /\bNormal\s*\(/g,
      "\\mathcal{N}(",
    )
    .replace(
      /\b(Poisson|Binomial|Bernoulli|Uniform|Exponential|Gamma|Beta|Geometric)\s*\(/g,
      "\\operatorname{$1}(",
    );

  // Distribution relation.
  value = value.replace(
    /\s*(?:~|∼)\s*/g,
    " \\sim ",
  );

  // Conditional-probability bar.
  value = value.replace(
    /\|/g,
    "\\mid ",
  );

  return value.trim();
}

function inlineMath(
  raw: string,
) {
  return `$${latexifyLegacyMath(
    raw,
  )}$`;
}

function wrapBalancedCalls(
  input: string,
) {
  const names = [
    "Corr",
    "Cov",
    "Var",
    "Pr",
    "P",
    "E",
  ];

  let output = "";
  let index = 0;

  while (index < input.length) {
    let matchedName:
      | string
      | null = null;

    for (const name of names) {
      if (
        input.startsWith(
          name,
          index,
        )
      ) {
        const previous =
          index > 0
            ? input[index - 1]
            : "";

        const after =
          input[
            index +
              name.length
          ] || "";

        if (
          !/[A-Za-z0-9_]/.test(
            previous,
          ) &&
          (
            after === "(" ||
            after === "["
          )
        ) {
          matchedName = name;
          break;
        }
      }
    }

    if (!matchedName) {
      output += input[index];
      index += 1;
      continue;
    }

    const openIndex =
      index +
      matchedName.length;

    const opening =
      input[openIndex];

    const closing =
      opening === "("
        ? ")"
        : "]";

    let depth = 1;
    let cursor =
      openIndex + 1;

    while (
      cursor <
        input.length &&
      depth > 0
    ) {
      if (
        input[cursor] ===
        opening
      ) {
        depth += 1;
      } else if (
        input[cursor] ===
        closing
      ) {
        depth -= 1;
      }

      cursor += 1;
    }

    if (depth !== 0) {
      output += input[index];
      index += 1;
      continue;
    }

    const expression =
      input.slice(
        index,
        cursor,
      );

    output +=
      inlineMath(expression);

    index = cursor;
  }

  return output;
}

function normalizePlainText(
  source: string,
) {
  let text = source;

  // Distribution statements:
  // X~Poisson(lambda), X ~ N(...), etc.
  text = text.replace(
    /\b([A-Z][A-Za-z0-9_]*|[A-Z])\s*(?:~|∼)\s*(N|Normal|Poisson|Binomial|Bernoulli|Uniform|Exponential|Gamma|Beta|Geometric)\s*\(([^)\n]+)\)/g,
    (
      _match,
      variable,
      distribution,
      parameters,
    ) =>
      inlineMath(
        `${variable}~${distribution}(${parameters})`,
      ),
  );

  // Standalone distribution notation such as
  // N(70,10²).
  text = text.replace(
    /\b(N|Normal|Poisson|Binomial|Bernoulli|Uniform|Exponential|Gamma|Beta|Geometric)\s*\(([^)\n]+)\)/g,
    (
      match,
      distribution,
      parameters,
      offset,
      full,
    ) => {
      const before =
        full.slice(
          Math.max(
            0,
            offset - 1,
          ),
          offset,
        );

      // Do not touch if already preceded by $.
      if (before === "$") {
        return match;
      }

      return inlineMath(
        `${distribution}(${parameters})`,
      );
    },
  );

  // f_X(x), F_Y(y), G_X(s), etc.
  text = text.replace(
    /\b([fFpMG])_([A-Za-z0-9]+)\(([^)\n]+)\)/g,
    (
      _match,
      fn,
      subscript,
      argument,
    ) =>
      inlineMath(
        `${fn}_${subscript}(${argument})`,
      ),
  );

  // Simple function notation f(x), F(x).
  text = text.replace(
    /\b([fF])\(([A-Za-z][A-Za-z0-9_]*)\)/g,
    (_match, fn, argument) =>
      inlineMath(
        `${fn}(${argument})`,
      ),
  );

  // Balanced P(...), E[...], Var(...), etc.
  text = wrapBalancedCalls(text);

  // Common range / support statements:
  // 0<x<1, x>0, X≤130, sigma²<∞.
  text = text.replace(
    /(?<![$A-Za-z0-9_])((?:-?\d+(?:\.\d+)?|[A-Za-z][A-Za-z0-9_]*|[αβγδεθλμνξπρστφχψω][²³]?)(?:\s*(?:<=|>=|<|>|≤|≥)\s*(?:-?\d+(?:\.\d+)?|[A-Za-z][A-Za-z0-9_]*|∞)){1,2})(?![$A-Za-z0-9_])/g,
    (match) =>
      inlineMath(match),
  );

  // Variable assignments frequently found in assessment text:
  // X=130, Y=X², lambda=p, z=1.5.
  text = text.replace(
    /(?<![$A-Za-z0-9_])([A-Za-zαβγδεθλμνξπρστφχψω][A-Za-z0-9_]*(?:²|³)?\s*=\s*(?:-?\d+(?:\.\d+)?|[A-Za-zαβγδεθλμνξπρστφχψω][A-Za-z0-9_]*(?:²|³)?))(?![$A-Za-z0-9_])/g,
    (match) =>
      inlineMath(match),
  );

  // Legacy exponential notation:
  // e^-3, e^(−x), 2^(-1/3).
  text = text.replace(
    /(?<![$A-Za-z0-9_])([A-Za-z0-9]+(?:\^\([^)\n]+\)|\^-?[A-Za-z0-9.]+))(?![$A-Za-z0-9_])/g,
    (match) =>
      inlineMath(match),
  );

  // Square-root expressions.
  text = text.replace(
    /(?<![$A-Za-z0-9_])((?:√\s*[A-Za-z0-9_]+|sqrt\([^)]+\)))(?![$A-Za-z0-9_])/g,
    (match) =>
      inlineMath(match),
  );

  // Common Greek mathematical tokens left in prose.
  text = text.replace(
    /(?<![$A-Za-z0-9_])([αβγδεθλμνξπρστφχψωΦΣΩ](?:[0-9]+|²|³)?)(?![$A-Za-z0-9_])/g,
    (match) =>
      inlineMath(match),
  );

  // X̄_n / p̂ style copied notation.
  text = text.replace(
    /(?<![$A-Za-z0-9_])([A-Za-z][\u0304\u0302](?:_[A-Za-z0-9]+)?)(?![$A-Za-z0-9_])/g,
    (match) =>
      inlineMath(match),
  );

  return text;
}

function normalizeLegacyMath(
  content: string,
) {
  // Preserve material already authored as proper
  // inline/display mathematics and only normalize
  // legacy plain-text portions.
  const protectedMath =
    /(\$\$[\s\S]*?\$\$|\$[^$\n]+\$)/g;

  const pieces =
    content.split(
      protectedMath,
    );

  return pieces
    .map((piece) => {
      if (
        piece.startsWith("$")
      ) {
        return piece;
      }

      return normalizePlainText(
        piece,
      );
    })
    .join("");
}

export default function AcademicMarkdown({
  content,
  className,
}: AcademicMarkdownProps) {
  const classes = [
    styles.root,
    className,
  ]
    .filter(Boolean)
    .join(" ");

  const normalized =
    normalizeLegacyMath(
      removeBoxedWrappers(
        content,
      ),
    );

  return (
    <div className={classes}>
      <ReactMarkdown
        skipHtml
        remarkPlugins={[
          remarkMath,
          [
            remarkGfm,
            {
              // Statistical distribution notation
              // commonly uses X~Distribution(...).
              // Never interpret one tilde as GFM
              // strikethrough.
              singleTilde: false,
            },
          ],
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
        {normalized}
      </ReactMarkdown>
    </div>
  );
}
