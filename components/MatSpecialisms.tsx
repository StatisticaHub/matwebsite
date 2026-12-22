import Link from "next/link";
import { coreSubjects } from "@/lib/tutoring-data";

export default function MatSpecialisms() {
  return <div className="mat2-fields">
    {coreSubjects.map((subject, index) => (
      <details key={subject.slug} className="mat2-field" name="mat2-specialism">
        <summary><span className="mat2-index">0{index + 1}</span><span>{subject.name}</span><span className="mat2-plus" aria-hidden="true">+</span></summary>
        <div className="mat2-field-content">
          <p>{subject.short}</p>
          <div className="mat2-tags">{subject.topics.slice(0, 5).map(topic => <span key={topic}>{topic}</span>)}</div>
          <Link href={`/subjects/${subject.slug}`} className="mat2-text-link">Explore {subject.name} <span aria-hidden="true">↗</span></Link>
        </div>
      </details>
    ))}
  </div>;
}
