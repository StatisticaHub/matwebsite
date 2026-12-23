import MatRegionalPage from "@/components/MatRegionalPage";
import type { MarketSlug } from "@/lib/market-pages";

export default function MarketDataAnalysisPage({ market }: { market: MarketSlug }) {
  return <MatRegionalPage market={market} kind="software" />;
}
