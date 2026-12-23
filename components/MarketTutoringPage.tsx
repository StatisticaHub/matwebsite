import MatRegionalPage from "@/components/MatRegionalPage";
import type { MarketSlug } from "@/lib/market-pages";

export default function MarketTutoringPage({ market }: { market: MarketSlug }) {
  return <MatRegionalPage market={market} kind="overview" />;
}
