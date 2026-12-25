"use client";

import Link from "next/link";
import MatCourseArtwork from "@/components/MatCourseArtwork";
import { useState } from "react";
import { courseArea, courseAreas, courseLevel, publicCourseCode, type PublicCourseCard } from "@/lib/public-course-catalogue";

export default function MatCourseCatalogue({ courses }: { courses: PublicCourseCard[] }) {
  const [query, setQuery] = useState("");
  const [area, setArea] = useState("all");
  const [level, setLevel] = useState("all");
  const terms = query.trim().toLowerCase().split(/\s+/).filter(Boolean);
  const visible = courses.filter((course) => {
    const text = [course.title, course.code, course.description, courseArea(course.code).label, courseLevel(course.academic_level)].join(" ").toLowerCase();
    return (area === "all" || courseArea(course.code).key === area) && (level === "all" || course.academic_level === level) && terms.every((term) => text.includes(term));
  });
  const availableAreas = courseAreas.filter((item) => courses.some((course) => courseArea(course.code).key === item.key));
  const reset = () => { setQuery(""); setArea("all"); setLevel("all"); };

  if (!courses.length) return <div className="mat-course-empty"><h2>No courses published yet</h2><p>Explore free learning resources or request personalised tutoring in the meantime.</p><Link className="button button-secondary" href="/learn">Browse learning resources</Link></div>;

  return <>
    <div className="mat-course-filters" role="search" aria-label="Search published courses">
      <label>Search courses<input type="search" value={query} onChange={(event) => setQuery(event.target.value)} placeholder="Title, topic or course code" /></label>
      <label>Subject<select value={area} onChange={(event) => setArea(event.target.value)}><option value="all">All subjects</option>{availableAreas.map((item) => <option key={item.key} value={item.key}>{item.label}</option>)}</select></label>
      <label>Academic level<select value={level} onChange={(event) => setLevel(event.target.value)}><option value="all">All levels</option><option value="undergraduate">Undergraduate</option><option value="postgraduate">Postgraduate</option></select></label>
    </div>
    <div className="mat-course-results"><p role="status">{visible.length} {visible.length === 1 ? "course" : "courses"}{visible.length !== courses.length ? ` of ${courses.length}` : ""}</p>{(query || area !== "all" || level !== "all") && <button type="button" onClick={reset}>Clear filters</button>}</div>
    {visible.length ? <div className="mat-course-grid">{visible.map((course) => <article className="mat-course-card" key={course.id}>
      <MatCourseArtwork code={course.code}/><div className="mat-course-card-meta"><span>{courseArea(course.code).label}</span><span>{courseLevel(course.academic_level)}</span></div>
      <small>{publicCourseCode(course)}</small>
      <h2>{course.title}</h2>
      {course.description && <p>{course.description}</p>}
      {(course.moduleCount !== null || course.lessonCount !== null) && <dl className="mat-a034-card-facts">{course.moduleCount !== null && <div><dt>Modules</dt><dd>{course.moduleCount}</dd></div>}{course.lessonCount !== null && <div><dt>Lessons</dt><dd>{course.lessonCount}</dd></div>}</dl>}
      <Link className="mat-course-card-link" href={`/courses/${course.slug}`} aria-label={`View curriculum for ${course.title}`}>View curriculum <span aria-hidden="true">→</span></Link>
    </article>)}</div> : <div className="mat-course-empty"><h2>No matching courses</h2><p>Try another search term or clear your filters.</p><button className="button button-secondary" type="button" onClick={reset}>Clear filters</button></div>}
  </>;
}
