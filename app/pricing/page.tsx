import type { Metadata } from "next";
import Link from "next/link";
import { tutoringGuideRates, tutoringStartingPrice } from "@/lib/public-pricing";

export const metadata: Metadata = { title: "Tutoring fees", description: `Online specialist tutoring from ${tutoringStartingPrice} per hour. Compare guide rates by academic level and request a personalised quote.` };
export default function PricingPage() {
  return <div className="mat2-public">
    <section className="mat2-section mat2-soft"><div className="mat2-shell"><p className="mat2-kicker">One-to-one tutoring</p><h1>Know the cost before you book.</h1><p className="mat2-lead">Choose the level of support you need. These are starting hourly rates in GBP; we confirm the exact fee and session length before you agree.</p></div></section>
    <section className="mat2-section"><div className="mat2-shell"><div className="mat2-price-grid">{tutoringGuideRates.map(rate=><article key={rate.title} className="mat2-price-card"><h2>{rate.title}</h2><p className="mat2-price-amount"><span>From</span> <strong>£{rate.amount}</strong><span> / hour</span></p><p>{rate.description}</p><Link href={`/find-a-tutor?level=${encodeURIComponent(rate.level)}#tutoring-enquiry`} className="mat2-text-link">Request a quote ↗</Link></article>)}</div><p className="mat2-price-foot">Rates vary with tutor expertise, preparation and topic complexity. Existing agreed rates are unaffected by these published guide rates.</p></div></section>
    <section className="mat2-section mat2-soft"><div className="mat2-shell mat2-split"><div><h2>Studying outside the UK?</h2><p>Online tutoring enquiries are welcome internationally. Rates can be quoted in GBP, USD or CAD; tell us your location and preferred session times. We confirm the currency and amount before booking.</p><Link href="/find-a-tutor" className="mat2-primary">Request tutoring ↗</Link></div><div><h3>What to expect</h3><p>One-to-one teaching, guided practice and access to materials shared by your tutor. Availability and any recording arrangements are confirmed separately.</p><Link href="/how-it-works" className="mat2-text-link">How tutoring works ↗</Link></div></div></section>
  </div>;
}
