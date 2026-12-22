// Advertised guide rates only. Never use these to recalculate existing session fees.
export const tutoringGuideRates = [
  { title: "Undergraduate", level: "Undergraduate", amount: 25, description: "University modules, mathematical foundations, statistics and introductory life sciences." },
  { title: "Postgraduate", level: "Master's", amount: 35, description: "Advanced methods, statistical modelling, bioinformatics and postgraduate modules." },
  { title: "Research-level learning", level: "PhD / Research", amount: 45, description: "Specialist methodology, reproducible workflows and research skills training." },
] as const;
export const tutoringStartingPrice = `£${tutoringGuideRates[0].amount}`;
