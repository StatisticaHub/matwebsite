import AcademicMarkdown from "@/components/AcademicMarkdown";
import styles from "./AcademicQuestionPreview.module.css";

type Option = {
  id: string;
  option_key: string;
  option_text: string;
  is_correct: boolean;
  explanation: string | null;
  sort_order: number;
};

type Hint = {
  id: string;
  hint_text: string;
  hint_level: number;
  sort_order: number;
};

type Solution = {
  id: string;
  final_answer: string | null;
  solution_text: string;
  marking_guidance: string | null;
  common_errors: string | null;
};

export default function AcademicQuestionPreview({
  prompt,
  academicLevel,
  options,
  hints,
  solution,
}: {
  prompt: string;
  academicLevel: string;
  options: Option[];
  hints: Hint[];
  solution: Solution | null;
}) {
  return (
    <section className={styles.shell}>
      <div className={styles.head}>
        <div>
          <span className={styles.eyebrow}>Scholarly rendered question</span>
          <h2>Assessment preview</h2>
        </div>
        <span className={styles.level}>
          {academicLevel.replaceAll("_", " ")}
        </span>
      </div>

      <article className={styles.prompt}>
        <AcademicMarkdown content={prompt} />
      </article>

      {options.length ? (
        <section className={styles.block}>
          <h3>Options</h3>
          <div className={styles.optionList}>
            {options.map((option) => (
              <article className={styles.option} key={option.id}>
                <div className={styles.optionKey}>{option.option_key}</div>
                <div className={styles.optionBody}>
                  <AcademicMarkdown content={option.option_text} />
                  {option.explanation ? (
                    <details className={styles.explanation}>
                      <summary>Option explanation</summary>
                      <AcademicMarkdown content={option.explanation} />
                    </details>
                  ) : null}
                </div>
              </article>
            ))}
          </div>
        </section>
      ) : null}

      {hints.length ? (
        <section className={styles.block}>
          <h3>Progressive hints</h3>
          <div className={styles.hintList}>
            {hints.map((hint) => (
              <details className={styles.hint} key={hint.id}>
                <summary>Hint {hint.hint_level}</summary>
                <AcademicMarkdown content={hint.hint_text} />
              </details>
            ))}
          </div>
        </section>
      ) : null}

      {solution ? (
        <section className={styles.solution}>
          <div className={styles.solutionHead}>
            <h3>Canonical worked solution</h3>
            <span>Admin / academic review</span>
          </div>
          <div className={styles.solutionBody}>
            <AcademicMarkdown content={solution.solution_text} />
          </div>
          {solution.final_answer ? (
            <section className={styles.subBlock}>
              <h4>Final answer</h4>
              <AcademicMarkdown content={solution.final_answer} />
            </section>
          ) : null}
          {solution.marking_guidance ? (
            <section className={styles.subBlock}>
              <h4>Marking guidance</h4>
              <AcademicMarkdown content={solution.marking_guidance} />
            </section>
          ) : null}
          {solution.common_errors ? (
            <section className={styles.subBlock}>
              <h4>Common errors</h4>
              <AcademicMarkdown content={solution.common_errors} />
            </section>
          ) : null}
        </section>
      ) : null}
    </section>
  );
}
