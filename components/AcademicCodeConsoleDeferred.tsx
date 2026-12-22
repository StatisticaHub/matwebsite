"use client";

import dynamic from "next/dynamic";
import { useState } from "react";
import type { AcademicCodeConsoleProps } from "./AcademicCodeConsole";
import styles from "./AcademicCodeConsole.module.css";

const CodingConsole = dynamic(() => import("./AcademicCodeConsole"), {
  ssr: false,
  loading: () => (
    <p role="status" className={styles.deferredStatus}>Loading coding workspace…</p>
  ),
});

// Mount each exercise only after the learner chooses to use it. This prevents
// multiple Python workers from starting merely because a lesson is opened.
export default function AcademicCodeConsoleDeferred(props: AcademicCodeConsoleProps) {
  const [opened, setOpened] = useState(false);
  if (opened) return <CodingConsole {...props} />;
  const languages = [props.allowPython !== false ? "Python" : null, props.allowR !== false ? "R" : null].filter(Boolean);
  return (
    <section className={`${styles.console} ${styles.deferred}`}>
      <div>
        <span className={styles.eyebrow}>Optional coding workspace</span>
        <h3>{props.title || "Interactive coding"}</h3>
        {props.instructions ? <p>{props.instructions}</p> : null}
        <p>{languages.join(" / ")} · Runs locally in your browser</p>
      </div>
      <button type="button" className={styles.runButton} onClick={() => setOpened(true)}>
        Open coding workspace
      </button>
    </section>
  );
}
