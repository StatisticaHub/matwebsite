import Link from "next/link";
import type { Resource } from "@/lib/resources";

export type ResourceCardData = Pick<Resource, "slug" | "title" | "description" | "category" | "readTime" | "level">;

export default function LearningResourceCard({ resource }: { resource: ResourceCardData }) {
  return (
    <Link href={`/learn/${resource.slug}`} className="card resource-card learning-resource-card">
      <div className="learning-resource-meta">
        <span>{resource.category}</span>
        <small>{resource.readTime} read</small>
      </div>
      <h3>{resource.title}</h3>
      <p>{resource.description}</p>
      <div className="learning-resource-footer">
        <span>{resource.level}</span>
        <strong className="text-link">Read guide <span aria-hidden="true">→</span></strong>
      </div>
    </Link>
  );
}
