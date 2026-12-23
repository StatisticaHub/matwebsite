import test from "node:test";
import assert from "node:assert/strict";
import { existsSync, readFileSync } from "node:fs";
import { additionalAdminTools, academicResourceTools, otherAdminTools } from "../lib/admin-tool-links.ts";

const all = [...additionalAdminTools, ...academicResourceTools, ...otherAdminTools];
const expected = ["system-health", "portals", "tutor-academy", "academic", "academic-knowledge", "question-bank", "academic-publishing", "business-intelligence", "testimonials", "analytics", "ga4-lifecycle", "content-growth", "nurture", "teaching-intelligence", "ai-tutor", "ai-operations"].map(s => `/admin/${s}`).sort();
const read = path => readFileSync(new URL(`../${path}`, import.meta.url), "utf8");

test("six primary additional tools, three resource tools and seven other tools", () => {
  assert.deepEqual([additionalAdminTools.length, academicResourceTools.length, otherAdminTools.length], [6,3,7]);
});
test("all original destinations are preserved exactly once", () => {
  assert.deepEqual(all.map(x => x.href).sort(), expected);
});
test("all tool destinations resolve to existing protected admin pages", () => {
  for (const {href} of all) assert.ok(existsSync(new URL(`../app/admin/(protected)/${href.slice(7)}/page.tsx`, import.meta.url)), href);
});
test("sidebar renders only primary additional tools and recognises nested pages", () => {
  const sidebar = read("components/AdminSidebarNav.tsx");
  assert.match(sidebar, /additionalAdminTools\.map\(item => renderLink/);
  assert.match(sidebar, /academicResourceTools\.some/);
  assert.match(sidebar, /otherAdminTools\.some/);
  assert.doesNotMatch(sidebar, /otherAdminTools\.map\(item => renderLink/);
});
test("settings and academic landing page render the moved destinations", () => {
  assert.match(read("app/admin/(protected)/settings/page.tsx"), /otherAdminTools\.map/);
  assert.match(read("app/admin/(protected)/academic/page.tsx"), /academicResourceTools\.map/);
});
