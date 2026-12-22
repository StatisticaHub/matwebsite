import type { Metadata } from "next";
import Link from "next/link";
import MatSpecialisms from "@/components/MatSpecialisms";
export const metadata: Metadata = { title:"Subjects", description:"Explore statistics, mathematics, biostatistics, bioinformatics and biotechnology." };
export default function Page(){return <div className="mat2-public"><section className="mat2-section mat2-soft"><div className="mat2-shell"><p className="mat2-kicker">Our academic specialisms</p><h1>Explore our subjects.</h1><p className="mat2-lead">Five connected disciplines for university, postgraduate and research-level learning.</p></div></section><section className="mat2-section"><div className="mat2-shell mat2-split"><div><h2>Choose a discipline.</h2><p>Open a subject to see its topics and available learning support.</p><Link href="/find-a-tutor" className="mat2-primary">Request tutoring ↗</Link></div><MatSpecialisms/></div></section></div>}
