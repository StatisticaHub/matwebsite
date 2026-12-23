// Course-source metadata only. No student information or content changes.
const sourceTypes: Record<string, Record<string,string>> = {
  "Experiments, sample spaces and events": {
    "1. Why probability begins with a model": "orientation",
    "2. Outcomes, sample spaces and the resolution of observation": "theory",
    "3. Event operations and their logical interpretation": "theory",
    "4. Set reasoning and the mathematics of partitions": "proof",
    "5. Worked examples: from protocol to event": "worked_example",
    "6. Exact enumeration and computational reasoning": "computation",
    "7. Independent practice — construct and justify": "practice",
    "8. Detailed solutions, mastery and further reading": "summary"
  },
  "Axiomatic probability": {
    "1. Why an axiomatic foundation is necessary": "orientation",
    "2. Sigma-algebras: which events may be assigned probabilities?": "theory",
    "3. Kolmogorov's axioms and construction of measures": "theory",
    "4. Fundamental consequences of the axioms": "derivation",
    "5. Continuity of probability and almost-sure events": "proof",
    "6. Worked examples and quantitative interpretation": "worked_example",
    "7. Computing finite and countable probabilities": "computation",
    "8. Independent practice": "practice",
    "9. Solutions, common errors and references": "summary"
  },
  "Event identities and inclusion–exclusion": {
    "1. The problem of overlapping events": "orientation",
    "2. De Morgan identities and event complements": "theory",
    "3. Three events: deriving the correction terms": "derivation",
    "4. General inclusion–exclusion via indicator functions": "proof",
    "5. Bonferroni bounds and incomplete overlap information": "extension",
    "6. Worked examples and applications": "worked_example",
    "7. Exact computational verification": "computation",
    "8. Independent practice": "practice",
    "9. Detailed solutions and references": "summary"
  },
  "Counting and combinatorial probability": {
    "1. Counting as a mathematical modelling method": "orientation",
    "2. The addition and multiplication principles": "theory",
    "3. Ordered arrangements and permutations": "derivation",
    "4. Unordered selections, combinations and identities": "proof",
    "5. Advanced counting: occupancy, constraints and symmetry": "extension",
    "6. Worked problems with complete reasoning": "worked_example",
    "7. Reproducible exact counting and numerical stability": "computation",
    "8. Independent practice": "practice",
    "9. Detailed solutions, review and references": "summary"
  },
  "Conditional probability": {
    "Conditioning changes the information set": "orientation",
    "Definition and interpretation": "theory",
    "Conditional probability is a probability measure": "proof",
    "Calculations from the observation protocol": "worked_example",
    "Selection, conditioning and a limitation": "application",
    "Independent problems": "practice",
    "Solutions and mastery": "summary"
  },
  "Multiplication rule and event partitions": {
    "Decomposing a complex experiment": "orientation",
    "Chain rule and partitions": "theory",
    "Why total probability works": "proof",
    "Trees, partitions and stopping rules": "worked_example",
    "Weighted risk and standardisation": "application",
    "Independent problems": "practice",
    "Fully worked answers": "summary"
  },
  "Bayes' theorem and inverse probability": {
    "Inverting a probability statement": "orientation",
    "Bayes' theorem and diagnostic terminology": "theory",
    "Proof and posterior odds": "derivation",
    "Diagnostic evidence and competing explanations": "worked_example",
    "Sensitivity of posterior and research interpretation": "application",
    "Independent problems": "practice",
    "Detailed solutions": "summary"
  },
  "Independence of events": {
    "What independence actually asserts": "orientation",
    "Independence and conditional independence": "theory",
    "Complements and independent collections": "proof",
    "Pairwise does not imply mutual": "worked_example",
    "Independence is model-specific": "extension",
    "Independent problems": "practice",
    "Solutions and checks": "summary"
  },
  "Sequential experiments and Bayesian updating": {
    "Evidence arrives sequentially": "orientation",
    "Sequential updating": "theory",
    "Binary observations and a conjugate preview": "derivation",
    "Exact updates and repeated evidence": "worked_example",
    "A reproducible finite-hypothesis update": "computation",
    "Independent problems": "practice",
    "Detailed solutions": "summary"
  },
  "Random variables and induced distributions": {
    "From outcomes to quantities": "orientation",
    "Measurable maps and pushforward distributions": "theory",
    "Why an induced law is a measure": "proof",
    "Induced distributions and coupling": "worked_example",
    "Modelling observed versus latent variables": "application",
    "Independent problems": "practice",
    "Solutions": "summary"
  },
  "Discrete laws and PMFs": {
    "Discrete distributions as weighted countable sets": "orientation",
    "Probability mass function": "theory",
    "Normalisation and tail sums": "derivation",
    "Three forms of PMF calculation": "worked_example",
    "Truncation and renormalisation": "extension",
    "Independent problems": "practice",
    "Solutions": "summary"
  },
  "Continuous laws and PDFs": {
    "Continuous models and density": "orientation",
    "Density, area and units": "theory",
    "Normalisation and changes of interval": "derivation",
    "Areas and normalising constants": "worked_example",
    "Measurement precision and rounding": "application",
    "Independent problems": "practice",
    "Solutions": "summary"
  },
  "Cumulative distribution functions": {
    "One function describes every real-valued law": "orientation",
    "CDF properties and quantiles": "theory",
    "Continuity and inverse-transform sampling": "proof",
    "Reading CDFs and computing quantiles": "worked_example",
    "Quantile implementation with exact breakpoints": "computation",
    "Independent problems": "practice",
    "Solutions": "summary"
  },
  "Mixed distributions and distributional modelling": {
    "Discrete and continuous mechanisms can coexist": "orientation",
    "Mixed laws and CDF decomposition": "theory",
    "Moments and conditional interpretation": "derivation",
    "Zero costs, censoring and thresholds": "worked_example",
    "Hurdle versus mixture interpretation": "extension",
    "Independent problems": "practice",
    "Solutions": "summary"
  },
  "Mathematical expectation": {
    "Expectation is an average over the probability law": "orientation",
    "Definition, LOTUS and integrability": "theory",
    "Linearity and tail expectation": "proof",
    "Linear combinations, transformed functions and divergent means": "worked_example",
    "Expected loss and decision rules": "application",
    "Independent problems": "practice",
    "Solutions": "summary"
  },
  "Variance and standard deviation": {
    "Measuring spread relative to a mean": "orientation",
    "Variance identities": "theory",
    "Least squares property": "proof",
    "Calculations and dependence": "worked_example",
    "Numerical stability and scientific interpretation": "extension",
    "Independent problems": "practice",
    "Solutions": "summary"
  },
  "Raw and central moments": {
    "Higher moments reveal distributional features": "orientation",
    "Moment definitions and existence": "theory",
    "Relationships and transformations": "derivation",
    "Moments for standard and heavy-tailed laws": "worked_example",
    "Limits of moment summaries": "extension",
    "Independent problems": "practice",
    "Solutions": "summary"
  },
  "Probability and moment generating functions": {
    "Encoding a distribution in a function": "orientation",
    "PGF and MGF": "theory",
    "Independence, convolution and differentiation": "proof",
    "Derivations using transforms": "worked_example",
    "Cumulants and when transforms fail": "extension",
    "Independent problems": "practice",
    "Solutions": "summary"
  },
  "Characteristic functions and moment existence": {
    "Fourier transforms when moments are unavailable": "orientation",
    "Definition and properties": "theory",
    "Affine changes and continuity": "proof",
    "Three characteristic functions": "worked_example",
    "Positive definiteness and inversion": "extension",
    "Independent problems": "practice",
    "Solutions": "summary"
  },
  "Bernoulli and binomial distributions": {
    "From binary measurements to counts": "orientation",
    "Bernoulli and binomial probability laws": "theory",
    "Moments, generating functions and shape": "derivation",
    "Exact probabilities and interpretation": "worked_example",
    "Checking model assumptions": "application",
    "Exact and simulated calculations": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Geometric and negative binomial distributions": {
    "Waiting for success rather than counting within a fixed horizon": "orientation",
    "Geometric law and memorylessness": "theory",
    "Negative binomial construction and moments": "derivation",
    "Sequential problems": "worked_example",
    "When memorylessness fails": "application",
    "Comparing conventions": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Hypergeometric distribution": {
    "Finite-population sampling": "orientation",
    "Support and probability mass": "theory",
    "Finite-population correction": "derivation",
    "Auditing, margins and risk": "worked_example",
    "Sampling design and limitations": "application",
    "Exact finite-population enumeration": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Poisson distribution": {
    "Modelling event counts over exposure": "orientation",
    "Mass, moments and generating functions": "theory",
    "Rare-event limit and thinning": "derivation",
    "Exposure and competing event types": "worked_example",
    "Overdispersion and rate heterogeneity": "application",
    "Stable mass recurrence": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Multinomial and discrete model comparison": {
    "More than two outcomes per trial": "orientation",
    "Joint probability and covariance matrix": "theory",
    "PGF, grouping and conditioning": "derivation",
    "Applications": "worked_example",
    "Choosing a count model": "application",
    "Verify a covariance by simulation": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Uniform and exponential distributions": {
    "Continuous models of location and waiting time": "orientation",
    "Uniform distribution": "theory",
    "Exponential law, hazard and memorylessness": "derivation",
    "Calculations and unit conversions": "worked_example",
    "Constant versus changing hazards": "application",
    "Inverse-transform simulation": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Gamma distribution": {
    "Gamma function and positive waiting-time models": "orientation",
    "The gamma function and normalisation": "theory",
    "Moments and additive structure": "derivation",
    "Moment calculations and parameterisation": "worked_example",
    "Modelling implications": "application",
    "Numerical verification": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Beta distribution": {
    "Modelling continuous proportions": "orientation",
    "Beta integral and density": "theory",
    "Moments, gamma ratios and conjugacy": "derivation",
    "Shape, uncertainty and prediction": "worked_example",
    "Endpoint data and predictive heterogeneity": "application",
    "Gamma ratio check": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Normal distribution": {
    "The Gaussian model": "orientation",
    "Density and Gaussian integral": "theory",
    "Moments, MGF and sums": "derivation",
    "Standardisation and contrasts": "worked_example",
    "Exact Gaussian versus approximation": "application",
    "CDF, quantile and exact tails": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Chi-square, Student t and F distributions": {
    "Distribution families derived from Gaussian samples": "orientation",
    "Chi-square construction": "theory",
    "Student t and F densities and moments": "derivation",
    "Exact sampling quantities": "worked_example",
    "Assumptions and interpretation": "application",
    "Construct the variables directly": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Further continuous models and model selection": {
    "Choosing positive and heavy-tailed models": "orientation",
    "Weibull survival and hazard": "theory",
    "Lognormal and Cauchy laws": "derivation",
    "Comparing model predictions": "worked_example",
    "Distribution selection and diagnostics": "application",
    "Compare tail probabilities": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Joint distributions": {
    "From one measurement to a random vector": "orientation",
    "Joint laws and distribution functions": "theory",
    "Support and integration": "derivation",
    "From a table and from a region": "worked_example",
    "Research modelling and geometry": "application",
    "Exact joint sums": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Marginal distributions": {
    "Eliminating variables without losing probability": "orientation",
    "Marginal mass, density and CDF": "theory",
    "Marginalisation of a triangular density": "derivation",
    "Tables, latent variables and nonrectangular domains": "worked_example",
    "Marginal versus conditional effects": "application",
    "Check a nonrectangular support": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Conditional distributions": {
    "Conditional distributions extend conditional probabilities": "orientation",
    "Discrete and continuous definitions": "theory",
    "Conditional support and moments": "derivation",
    "Conditional predictions": "worked_example",
    "Conditioning and research design": "application",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Independence of random variables": {
    "Independence is a property of complete laws": "orientation",
    "Definitions and factorisation criteria": "theory",
    "Product support, transformations and multiple variables": "proof",
    "Testing factorisation": "worked_example",
    "Conditional independence and scientific modelling": "application",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Covariance, correlation and dependence": {
    "Quantifying linear dependence": "orientation",
    "Covariance and linear combinations": "theory",
    "Correlation bound and equality": "proof",
    "Covariance calculations": "worked_example",
    "Association measures and analysis": "application",
    "Verify nonlinear dependence": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Conditional expectation": {
    "Conditional expectation as a random prediction": "orientation",
    "Definitions and the tower property": "theory",
    "Best squared-error predictor": "proof",
    "Conditional means and random sums": "worked_example",
    "Prediction, missingness and conditioning choices": "application",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Conditional variance and mixture models": {
    "Separating uncertainty within and between groups": "orientation",
    "Law of total variance": "proof",
    "Random sums and two mixture families": "derivation",
    "Numerical decompositions": "worked_example",
    "Hierarchical data and research interpretation": "application",
    "Verify mixture moments": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Transformations of one random variable": {
    "Derived distributions and change of scale": "orientation",
    "CDF and inverse-density method": "theory",
    "Probability integral transform and simulation": "derivation",
    "Increasing, decreasing and many-to-one maps": "worked_example",
    "Model interpretation under nonlinear transformations": "application",
    "Inverse-transform check": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Sums of random variables": {
    "Adding uncertainties": "orientation",
    "Discrete and continuous convolution": "theory",
    "Triangular law and gamma sum": "derivation",
    "Exact sums and differences": "worked_example",
    "Aggregation and numerical methods": "application",
    "Exact convolution of two dice": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Multivariate transformations and Jacobians": {
    "Changing coordinates of a random vector": "orientation",
    "Change-of-variables theorem": "theory",
    "Ratio and total of independent gammas": "derivation",
    "Coordinate changes": "worked_example",
    "Units, log transformations and model design": "application",
    "Check normal radial construction": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Order statistics": {
    "Extremes and ordered observations": "orientation",
    "CDFs of minimum, maximum and kth order statistic": "theory",
    "Joint extremes and sample range": "derivation",
    "Extremes, quantiles and reliability": "worked_example",
    "Sample size changes extreme behaviour": "application",
    "Simulate order statistics": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Markov, Chebyshev and Jensen inequalities": {
    "What can be learned without knowing the complete distribution?": "orientation",
    "Markov and Chebyshev inequalities": "proof",
    "Jensen and exponential tail bounds": "proof",
    "Compare what the assumptions buy": "worked_example",
    "Risk reporting and interpretation": "application",
    "Compare upper-tail bounds": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Modes of convergence": {
    "Different meanings of approaching a random limit": "orientation",
    "Four convergence modes": "theory",
    "Valid implications": "proof",
    "Counterexamples and exact checks": "worked_example",
    "Continuous mapping and Slutsky": "extension",
    "Scientific and computational interpretation": "application",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Laws of large numbers": {
    "Why averages stabilise": "orientation",
    "Weak law under finite variance": "theory",
    "Finite mean and strong-law distinctions": "proof",
    "Sample size, accuracy and failure modes": "worked_example",
    "Empirical distributions and Monte Carlo": "application",
    "Bernoulli convergence demonstration": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Central limit theorem": {
    "The shape of sampling uncertainty": "orientation",
    "Statement and interpretation": "theory",
    "Characteristic-function derivation": "proof",
    "Approximation with appropriate scaling": "worked_example",
    "Quantitative accuracy and limitations": "extension",
    "Check a binomial approximation and simulate means": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Sampling distributions": {
    "Sampling distributions connect probability with inference": "orientation",
    "Mean, variance and sample proportion": "theory",
    "Exact normal sampling theory by orthogonal projection": "derivation",
    "Exact and approximate distributions": "worked_example",
    "Sampling design and standard errors": "application",
    "Verify sample variance and exact t construction": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Monte Carlo probability and uncertainty": {
    "Probability as a reproducible computational experiment": "orientation",
    "Monte Carlo estimation and uncertainty": "theory",
    "Variance reduction principles": "derivation",
    "Precision calculations and efficient simulation": "worked_example",
    "Reproducibility and model validation": "application",
    "Compare estimators at equal computational cost": "computation",
    "Independent practice": "practice",
    "Solutions and further reading": "summary"
  },
  "Integrated probability modelling": {
    "Integrated research case: diagnostic screening with heterogeneous risks": "orientation",
    "Define the data-generating process and estimands": "theory",
    "Exact marginal probabilities and count distributions": "derivation",
    "Sensitivity and dependence": "worked_example",
    "Reproducible analytical and Monte Carlo study": "computation",
    "Research interpretation and limitations": "application",
    "Capstone independent tasks": "practice",
    "Capstone solutions and synthesis": "summary"
  }
};
const labels: Record<string,string> = {
  orientation: "Introduction", theory: "Core theory", proof: "Proof",
  derivation: "Derivation", worked_example: "Worked example", practice: "Practice",
  summary: "Review", application: "Application", computation: "Computation", extension: "Further study"
};
const styles: Record<string,string> = {
  orientation: "orientation", theory: "theory", proof: "proof", derivation: "proof",
  worked_example: "example", practice: "practice", summary: "summary",
  application: "example", computation: "computation", extension: "extension"
};
function originalKind(lesson: string, title: string | null | undefined): string | undefined {
  if (!title || !Object.prototype.hasOwnProperty.call(sourceTypes,lesson)) return undefined;
  const row=sourceTypes[lesson];
  return Object.prototype.hasOwnProperty.call(row,title) ? row[title] : undefined;
}
export function resolveProbabilitySectionKind(lesson: string, title: string | null | undefined, fallback: string, isV2: boolean): string {
  const kind = isV2 ? originalKind(lesson,title) : undefined;
  return kind ? styles[kind] ?? fallback : fallback;
}
export function probabilitySectionLabel(lesson: string, title: string | null | undefined): string | undefined {
  const kind=originalKind(lesson,title); return kind ? labels[kind] : undefined;
}
