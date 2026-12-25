"use client";

import { useId, useMemo, useRef, useState, type ReactNode } from "react";
import "./mat-workspace-refinement.css";

type LibraryRow = { id: string; category: string; searchText: string; content: ReactNode };

export default function MatLibraryFilter({ rows, listClassName }: { rows: LibraryRow[]; listClassName: string }) {
  const id = useId();
  const [query, setQuery] = useState("");
  const [category, setCategory] = useState("");
  const searchRef = useRef<HTMLInputElement>(null);
  const categories = useMemo(() => [...new Set(rows.map(row => row.category))].sort((a,b) => a.localeCompare(b)), [rows]);
  const effectiveCategory = categories.includes(category) ? category : "";
  const visible = useMemo(() => {
    const words = query.trim().toLocaleLowerCase().split(/\s+/).filter(Boolean);
    return rows.filter(row => (!effectiveCategory || row.category === effectiveCategory) && words.every(word => row.searchText.includes(word)));
  }, [rows, query, effectiveCategory]);
  return <div className="mat-library-filter">
    <div className="mat-library-controls">
      <label htmlFor={`${id}-search`}>Search files<input ref={searchRef} type="search" id={`${id}-search`} placeholder="Title, filename or description" value={query} onChange={event => setQuery(event.target.value)} /></label>
      <label htmlFor={`${id}-category`}>File type<select id={`${id}-category`} value={effectiveCategory} onChange={event => setCategory(event.target.value)}><option value="">All types</option>{categories.map(c => <option key={c} value={c}>{c}</option>)}</select></label>
    </div>
    <div className="mat-library-results"><span role="status" aria-live="polite">{visible.length} of {rows.length} files</span>{(query || effectiveCategory) && <button type="button" onClick={() => {setQuery("");setCategory("");searchRef.current?.focus();}}>Clear filters</button>}</div>
    {visible.length ? <div className={listClassName}>{visible.map(row => <div className="mat-library-item" key={row.id}>{row.content}</div>)}</div> : <p className="mat-library-empty">No matching files. Try another search or file type.</p>}
  </div>;
}
