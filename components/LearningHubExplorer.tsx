"use client";

import { useMemo, useState } from "react";
import LearningResourceCard, { type ResourceCardData } from "@/components/LearningResourceCard";
import type { Resource, ResourceCategory } from "@/lib/resources";

type SearchResource = ResourceCardData & Pick<Resource, "categorySlug" | "keywords" | "takeaways" | "featured">;
type Props = { resources: SearchResource[]; categories: ResourceCategory[] };

export default function LearningHubExplorer({ resources, categories }: Props) {
  const [query, setQuery] = useState("");
  const [category, setCategory] = useState("all");
  const [level, setLevel] = useState("all");
  const filtered = useMemo(() => {
    const terms = query.toLowerCase().trim().split(/\s+/).filter(Boolean);
    return resources.filter(resource => {
      if (category !== "all" && resource.categorySlug !== category) return false;
      if (level !== "all" && resource.level !== "All levels" && !resource.level.split(" · ").includes(level)) return false;
      const searchable = [resource.title, resource.description, resource.category, resource.level, ...resource.keywords, ...resource.takeaways].join(" ").toLowerCase();
      return terms.every(term => searchable.includes(term));
    }).sort((a, b) => Number(Boolean(b.featured)) - Number(Boolean(a.featured)) || a.title.localeCompare(b.title));
  }, [category, level, query, resources]);

  function clear() { setQuery(""); setCategory("all"); setLevel("all"); }
  return (
    <div className="learning-explorer mat-learn-explorer">
      <div className="mat-learn-filters">
        <label><span>Search guides</span><input type="search" value={query} onChange={e => setQuery(e.target.value)} placeholder="e.g. regression, R, survival analysis" /></label>
        <label><span>Topic</span><select value={category} onChange={e => setCategory(e.target.value)}><option value="all">All topics</option>{categories.map(item => <option value={item.slug} key={item.slug}>{item.name}</option>)}</select></label>
        <label><span>Academic level</span><select value={level} onChange={e => setLevel(e.target.value)}><option value="all">All levels</option>{["Foundation", "School", "Undergraduate", "Master's", "Research"].map(item => <option key={item}>{item}</option>)}</select></label>
      </div>
      <div className="learning-results-head">
        <strong role="status" aria-live="polite">{filtered.length} of {resources.length} guides</strong>
        {(query || category !== "all" || level !== "all") && <button type="button" className="text-button" onClick={clear}>Clear filters</button>}
      </div>
      {filtered.length ? <div className="resource-grid resource-grid-page">{filtered.map(resource => <LearningResourceCard key={resource.slug} resource={resource} />)}</div> : <div className="mat-learn-empty"><h3>No matching guides</h3><p>Try a different term or clear the filters.</p><button className="button button-secondary" type="button" onClick={clear}>Clear filters</button></div>}
    </div>
  );
}
