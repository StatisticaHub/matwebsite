import { createHash } from "node:crypto";
// Server-side presentation only; exact body hashes prevent overriding later edits.
type StudyExample = {heading:string;description:string;rows:[string,string][];formula:string;question:string;answer:string;number:number};
export const probabilityStudyExamples:Record<string,StudyExample> = {
  "Experiments, sample spaces and events": {
    "heading": "From outcomes to events",
    "description": "A fair die has six equally likely outcomes.",
    "rows": [
      [
        "Outcome 1,3,5",
        "Odd"
      ],
      [
        "Outcome 2,4,6",
        "Even"
      ],
      [
        "Event A={2,4,6}",
        "3 outcomes"
      ]
    ],
    "formula": "P(A)=3/6=1/2",
    "question": "Is the event the same as one outcome?",
    "answer": "No. An event is a set of outcomes.",
    "number": 1
  },
  "Axiomatic probability": {
    "heading": "A probability measure",
    "description": "Assign probability to a three-outcome experiment.",
    "rows": [
      [
        "a",
        "0.2"
      ],
      [
        "b",
        "0.3"
      ],
      [
        "c",
        "0.5"
      ]
    ],
    "formula": "P(\\Omega)=0.2+0.3+0.5=1",
    "question": "What is P({a,c})?",
    "answer": "0.7, by additivity over disjoint outcomes.",
    "number": 2
  },
  "Event identities and inclusion–exclusion": {
    "heading": "Avoid double counting",
    "description": "A has probability 0.6, B has probability 0.5, and their overlap is 0.2.",
    "rows": [
      [
        "A only",
        "0.4"
      ],
      [
        "Both",
        "0.2"
      ],
      [
        "B only",
        "0.3"
      ],
      [
        "Neither",
        "0.1"
      ]
    ],
    "formula": "P(A\\cup B)=0.6+0.5-0.2=0.9",
    "question": "Why subtract the overlap?",
    "answer": "It was counted twice.",
    "number": 3
  },
  "Counting and combinatorial probability": {
    "heading": "Order versus selection",
    "description": "Choose two distinct items from A, B and C.",
    "rows": [
      [
        "AB and BA",
        "two ordered outcomes"
      ],
      [
        "AC and CA",
        "two ordered outcomes"
      ],
      [
        "BC and CB",
        "two ordered outcomes"
      ]
    ],
    "formula": "{}_{3}P_2=6,\\qquad \\binom32=3",
    "question": "When do we divide by 2 factorial?",
    "answer": "When the order of the two selected items is irrelevant.",
    "number": 4
  },
  "Conditional probability": {
    "heading": "Restrict the sample space",
    "description": "A fair die is known to have landed even.",
    "rows": [
      [
        "Original outcomes",
        "1, 2, 3, 4, 5, 6"
      ],
      [
        "Known even",
        "2, 4, 6"
      ],
      [
        "Greater than 3 within even",
        "4, 6"
      ]
    ],
    "formula": "P(X>3\\mid X\\text{ even})=2/3",
    "question": "Why is the denominator 3?",
    "answer": "Only three outcomes remain possible under the conditioning event.",
    "number": 5
  },
  "Multiplication rule and event partitions": {
    "heading": "Sum across branches",
    "description": "Group A is 60% of the population with risk 0.1; group B is 40% with risk 0.3.",
    "rows": [
      [
        "A and event",
        "0.06"
      ],
      [
        "B and event",
        "0.12"
      ],
      [
        "Total event",
        "0.18"
      ]
    ],
    "formula": "P(E)=0.6(0.1)+0.4(0.3)=0.18",
    "question": "Which group contributes more event probability?",
    "answer": "B, despite having a smaller population share.",
    "number": 6
  },
  "Bayes' theorem and inverse probability": {
    "heading": "Invert the diagnostic probability",
    "description": "In a hypothetical 1,000-person population, 100 have a condition. Sensitivity is 90%, false-positive rate 10%.",
    "rows": [
      [
        "True positive",
        "90"
      ],
      [
        "False positive",
        "90"
      ],
      [
        "All positive",
        "180"
      ]
    ],
    "formula": "P(D\\mid +)=90/180=0.5",
    "question": "Is sensitivity equal to positive predictive value?",
    "answer": "No. Sensitivity is 90%, but PPV is 50% here.",
    "number": 7
  },
  "Independence of events": {
    "heading": "Independent versus disjoint",
    "description": "Toss two independent fair coins. A is first heads; B is second heads.",
    "rows": [
      [
        "HH",
        "A and B"
      ],
      [
        "HT",
        "A only"
      ],
      [
        "TH",
        "B only"
      ],
      [
        "TT",
        "Neither"
      ]
    ],
    "formula": "P(A\\cap B)=1/4=P(A)P(B)",
    "question": "Can disjoint positive-probability events be independent?",
    "answer": "No. Their intersection has probability zero, unlike the product.",
    "number": 8
  },
  "Sequential experiments and Bayesian updating": {
    "heading": "Sequential odds",
    "description": "Start with prior odds 1:4 and two conditional likelihood ratios of 3 and 2.",
    "rows": [
      [
        "Prior odds",
        "1:4"
      ],
      [
        "After evidence 1",
        "3:4"
      ],
      [
        "After evidence 2",
        "3:2"
      ]
    ],
    "formula": "O_{\\rm posterior}=\\tfrac14\\cdot3\\cdot2=\\tfrac32",
    "question": "What is the final posterior probability?",
    "answer": "3/5 = 0.6.",
    "number": 9
  },
  "Random variables and induced distributions": {
    "heading": "Push outcomes into a numerical law",
    "description": "Toss two fair coins and let X count heads. Each outcome has probability 1/4.",
    "rows": [
      [
        "TT",
        "0"
      ],
      [
        "HT, TH",
        "1"
      ],
      [
        "HH",
        "2"
      ]
    ],
    "formula": "P_X(\\{1\\})=P(X^{-1}(\\{1\\}))=1/2",
    "question": "Why can two different outcomes have the same realised value?",
    "answer": "X is a mapping, not necessarily one-to-one.",
    "number": 10
  },
  "Discrete laws and PMFs": {
    "heading": "Read a probability mass function",
    "description": "A discrete random variable takes values 0, 1, 2.",
    "rows": [
      [
        "0",
        "0.2"
      ],
      [
        "1",
        "0.5"
      ],
      [
        "2",
        "0.3"
      ]
    ],
    "formula": "\\sum_x p_X(x)=1",
    "question": "What is P(X at least 1)?",
    "answer": "0.8.",
    "number": 11
  },
  "Continuous laws and PDFs": {
    "heading": "Area, not height",
    "description": "X is uniform on [0,2], so the density is 1/2 throughout that interval.",
    "rows": [
      [
        "Interval [0,0.5]",
        "0.25"
      ],
      [
        "Interval [0.5,1.5]",
        "0.5"
      ],
      [
        "Interval [1.5,2]",
        "0.25"
      ]
    ],
    "formula": "P(0.5\\le X\\le1.5)=\\int_{0.5}^{1.5}\\tfrac12\\,dx=0.5",
    "question": "What is P(X=1)?",
    "answer": "Zero; a point has zero area under a density.",
    "number": 12
  },
  "Cumulative distribution functions": {
    "heading": "Build the CDF",
    "description": "A discrete law places mass 0.2, 0.5 and 0.3 at 0, 1 and 2.",
    "rows": [
      [
        "F(0)",
        "0.2"
      ],
      [
        "F(1)",
        "0.7"
      ],
      [
        "F(2)",
        "1"
      ]
    ],
    "formula": "F_X(x)=P(X\\le x)",
    "question": "What is the jump at x=1?",
    "answer": "0.5, the probability mass at 1.",
    "number": 13
  },
  "Mixed distributions and distributional modelling": {
    "heading": "Atom plus continuous mass",
    "description": "A variable is zero with probability 0.3; otherwise it is uniform on (0,1).",
    "rows": [
      [
        "Atom at zero",
        "0.3"
      ],
      [
        "Continuous component",
        "0.7"
      ],
      [
        "Total probability",
        "1"
      ]
    ],
    "formula": "F_X(x)=0.3+0.7x,\\quad 0\\le x\\le1",
    "question": "What is P(X=0)?",
    "answer": "0.3, not zero, because of the atom.",
    "number": 14
  },
  "Mathematical expectation": {
    "heading": "A weighted centre",
    "description": "A variable takes 0, 2, 6 with probabilities 0.35, 0.35, 0.30.",
    "rows": [
      [
        "0 × 0.35",
        "0"
      ],
      [
        "2 × 0.35",
        "0.7"
      ],
      [
        "6 × 0.30",
        "1.8"
      ]
    ],
    "formula": "\\mathbb E[X]=0+0.7+1.8=2.5",
    "question": "Is 2.5 a possible observation?",
    "answer": "No. It is the weighted mean.",
    "number": 15
  },
  "Variance and standard deviation": {
    "heading": "Spread around the same mean",
    "description": "Compare two equally weighted two-point laws.",
    "rows": [
      [
        "Law A",
        "−1, +1"
      ],
      [
        "Law B",
        "−2, +2"
      ],
      [
        "Variance A / B",
        "1 / 4"
      ]
    ],
    "formula": "\\operatorname{Var}(X)=\\mathbb E[X^2]-(\\mathbb E[X])^2",
    "question": "Which has greater standard deviation?",
    "answer": "B: 2 versus 1, with both means equal to zero.",
    "number": 16
  },
  "Raw and central moments": {
    "heading": "Raw versus central moments",
    "description": "X takes 1 and 3 equally often, so its mean is 2.",
    "rows": [
      [
        "Raw second moment",
        "5"
      ],
      [
        "Central second moment",
        "1"
      ],
      [
        "Central third moment",
        "0"
      ]
    ],
    "formula": "\\mathbb E[(X-2)^2]=1",
    "question": "Why is the third central moment zero?",
    "answer": "The deviations −1 and +1 have equal weight and cancel after cubing.",
    "number": 17
  },
  "Probability and moment generating functions": {
    "heading": "Encode a Bernoulli law",
    "description": "For X Bernoulli(0.4), the two probability masses become coefficients of a polynomial.",
    "rows": [
      [
        "Mass at 0",
        "0.6"
      ],
      [
        "Mass at 1",
        "0.4"
      ],
      [
        "PGF derivative at 1",
        "0.4"
      ]
    ],
    "formula": "G_X(s)=0.6+0.4s",
    "question": "What is G_X(1)?",
    "answer": "1, by total probability.",
    "number": 18
  },
  "Characteristic functions and moment existence": {
    "heading": "Characteristic functions exist without moments",
    "description": "The standard Cauchy distribution has characteristic function exp(−abs(t)).",
    "rows": [
      [
        "t = −1",
        "e⁻¹"
      ],
      [
        "t = 0",
        "1"
      ],
      [
        "t = 1",
        "e⁻¹"
      ]
    ],
    "formula": "\\varphi_X(t)=e^{-\\lvert t\\rvert}",
    "question": "Does the existence of this function imply a finite mean?",
    "answer": "No. The standard Cauchy mean does not exist.",
    "number": 19
  },
  "Bernoulli and binomial distributions": {
    "heading": "Count successes",
    "description": "Two independent Bernoulli trials have success probability 0.5.",
    "rows": [
      [
        "0 successes",
        "0.25"
      ],
      [
        "1 success",
        "0.5"
      ],
      [
        "2 successes",
        "0.25"
      ]
    ],
    "formula": "P(X=k)=\\binom2k(0.5)^2",
    "question": "Why is one success twice as likely as zero?",
    "answer": "There are two ordered sequences with exactly one success.",
    "number": 20
  },
  "Geometric and negative binomial distributions": {
    "heading": "Wait until first success",
    "description": "Independent trials have success probability 0.5.",
    "rows": [
      [
        "T=1",
        "0.5"
      ],
      [
        "T=2",
        "0.25"
      ],
      [
        "T=3",
        "0.125"
      ],
      [
        "T>3",
        "0.125"
      ]
    ],
    "formula": "P(T=k)=0.5^k,\\quad k\\ge1",
    "question": "What changes for the negative binomial waiting time?",
    "answer": "It counts trials until a specified number of successes, not just the first.",
    "number": 21
  },
  "Hypergeometric distribution": {
    "heading": "Sampling without replacement",
    "description": "An urn has two red and two blue balls. Draw two without replacement.",
    "rows": [
      [
        "0 red",
        "1/6"
      ],
      [
        "1 red",
        "4/6"
      ],
      [
        "2 red",
        "1/6"
      ]
    ],
    "formula": "P(X=k)=\\frac{\\binom2k\\binom2{2-k}}{\\binom42}",
    "question": "Why is this not binomial?",
    "answer": "The success probability for the second draw depends on the first draw.",
    "number": 22
  },
  "Poisson distribution": {
    "heading": "A count model",
    "description": "For a Poisson law with rate parameter 2, compare the first few masses.",
    "rows": [
      [
        "0 events",
        "0.1353"
      ],
      [
        "1 event",
        "0.2707"
      ],
      [
        "2 events",
        "0.2707"
      ],
      [
        "3 events",
        "0.1804"
      ]
    ],
    "formula": "P(X=k)=e^{-2}\\frac{2^k}{k!}",
    "question": "Do the displayed masses sum to 1?",
    "answer": "No; the omitted counts 4 and above contribute the rest.",
    "number": 23
  },
  "Multinomial and discrete model comparison": {
    "heading": "More than two outcomes",
    "description": "Two independent categorical trials have probabilities A=0.5, B=0.3, C=0.2.",
    "rows": [
      [
        "AA",
        "0.25"
      ],
      [
        "One A and one B",
        "0.30"
      ],
      [
        "One A and one C",
        "0.20"
      ]
    ],
    "formula": "P(N_A=1,N_B=1,N_C=0)=2(0.5)(0.3)",
    "question": "Where does the factor 2 come from?",
    "answer": "AB and BA are two different sequences producing the same counts.",
    "number": 24
  },
  "Uniform and exponential distributions": {
    "heading": "Waiting time and survival",
    "description": "For an exponential waiting time with rate 1, survival falls exponentially.",
    "rows": [
      [
        "t=0",
        "1"
      ],
      [
        "t=1",
        "0.368"
      ],
      [
        "t=2",
        "0.135"
      ],
      [
        "t=3",
        "0.050"
      ]
    ],
    "formula": "P(T>t)=e^{-t}",
    "question": "What is P(T>2 given T>1)?",
    "answer": "e⁻¹, by memorylessness.",
    "number": 25
  },
  "Gamma distribution": {
    "heading": "Add independent waiting times",
    "description": "Two independent exponential waiting times each have rate 1.",
    "rows": [
      [
        "First wait",
        "mean 1"
      ],
      [
        "Second wait",
        "mean 1"
      ],
      [
        "Total wait",
        "mean 2"
      ]
    ],
    "formula": "T_1+T_2\\sim\\operatorname{Gamma}(2,\\text{rate}=1)",
    "question": "What is the variance of the total?",
    "answer": "2, because the two independent variances add.",
    "number": 26
  },
  "Beta distribution": {
    "heading": "A distribution on proportions",
    "description": "Compare beta distributions by their shape parameters.",
    "rows": [
      [
        "Beta(1,1)",
        "mean 0.5"
      ],
      [
        "Beta(2,2)",
        "mean 0.5"
      ],
      [
        "Beta(2,5)",
        "mean 2/7"
      ]
    ],
    "formula": "\\mathbb E[X]=\\frac{\\alpha}{\\alpha+\\beta}",
    "question": "Which is uniform on (0,1)?",
    "answer": "Beta(1,1).",
    "number": 27
  },
  "Normal distribution": {
    "heading": "Standardise a normal measurement",
    "description": "A normal variable has mean 100 and standard deviation 15.",
    "rows": [
      [
        "X=85",
        "Z=−1"
      ],
      [
        "X=100",
        "Z=0"
      ],
      [
        "X=115",
        "Z=1"
      ]
    ],
    "formula": "Z=\\frac{X-100}{15}",
    "question": "What probability lies between 85 and 115?",
    "answer": "Approximately 0.683 under the normal model.",
    "number": 28
  },
  "Chi-square, Student t and F distributions": {
    "heading": "Three Gaussian-derived laws",
    "description": "Independent standard normal variables generate chi-square, t and F laws.",
    "rows": [
      [
        "Sum of squares",
        "chi-square"
      ],
      [
        "Normal divided by scaled chi-square root",
        "t"
      ],
      [
        "Ratio of independent scaled chi-squares",
        "F"
      ]
    ],
    "formula": "T=\\frac{Z}{\\sqrt{U/\\nu}},\\quad U\\sim\\chi^2_\\nu,\\ Z\\perp U",
    "question": "Why does Student t have heavier tails than normal?",
    "answer": "Its denominator is random and may be small.",
    "number": 29
  },
  "Further continuous models and model selection": {
    "heading": "Choose a suitable positive model",
    "description": "Model selection depends on support, hazard and tail behaviour.",
    "rows": [
      [
        "Exponential",
        "constant hazard"
      ],
      [
        "Weibull",
        "shape-dependent hazard"
      ],
      [
        "Lognormal",
        "positive, right-skewed"
      ]
    ],
    "formula": "h_{\\rm Weibull}(t)=\\frac{k}{\\lambda}(t/\\lambda)^{k-1}",
    "question": "Which Weibull shape gives a constant hazard?",
    "answer": "k=1, which reduces to the exponential model.",
    "number": 30
  },
  "Joint distributions": {
    "heading": "Read a joint mass table",
    "description": "A binary pair has a joint law over four possible pairs.",
    "rows": [
      [
        "(0,0)",
        "0.4"
      ],
      [
        "(0,1)",
        "0.1"
      ],
      [
        "(1,0)",
        "0.2"
      ],
      [
        "(1,1)",
        "0.3"
      ]
    ],
    "formula": "\\sum_x\\sum_y p_{X,Y}(x,y)=1",
    "question": "What is P(X=1 and Y=1)?",
    "answer": "0.3.",
    "number": 31
  },
  "Marginal distributions": {
    "heading": "Sum across rows",
    "description": "Use the joint masses p(0,0)=0.4, p(0,1)=0.1, p(1,0)=0.2, p(1,1)=0.3.",
    "rows": [
      [
        "X=0",
        "0.4+0.1=0.5"
      ],
      [
        "X=1",
        "0.2+0.3=0.5"
      ],
      [
        "Y=1",
        "0.1+0.3=0.4"
      ]
    ],
    "formula": "p_X(x)=\\sum_y p_{X,Y}(x,y)",
    "question": "Why do we sum rather than average?",
    "answer": "The events in the row are mutually exclusive and exhaustive for that X value.",
    "number": 32
  },
  "Conditional distributions": {
    "heading": "Normalise a conditional row",
    "description": "Given X=1, the joint probabilities of Y=0 and Y=1 are 0.2 and 0.3.",
    "rows": [
      [
        "Joint (1,0)",
        "0.2"
      ],
      [
        "Joint (1,1)",
        "0.3"
      ],
      [
        "Row total",
        "0.5"
      ]
    ],
    "formula": "P(Y=1\\mid X=1)=0.3/0.5=0.6",
    "question": "What is P(Y=0 given X=1)?",
    "answer": "0.4; the conditional row sums to 1.",
    "number": 33
  },
  "Independence of random variables": {
    "heading": "Check factorisation",
    "description": "Two Bernoulli variables each have marginal success probability 0.5.",
    "rows": [
      [
        "Independent joint P(1,1)",
        "0.25"
      ],
      [
        "Perfectly coupled P(1,1)",
        "0.5"
      ],
      [
        "Same marginal P(X=1)",
        "0.5"
      ]
    ],
    "formula": "p_{X,Y}(x,y)=p_X(x)p_Y(y)",
    "question": "Do equal marginal distributions imply independence?",
    "answer": "No; dependence is a property of the joint law.",
    "number": 34
  },
  "Covariance, correlation and dependence": {
    "heading": "Dependence without correlation",
    "description": "X is uniform on {−1,0,1}; define Y=X².",
    "rows": [
      [
        "X=−1",
        "Y=1"
      ],
      [
        "X=0",
        "Y=0"
      ],
      [
        "X=1",
        "Y=1"
      ]
    ],
    "formula": "\\operatorname{Cov}(X,X^2)=0",
    "question": "Are X and Y independent?",
    "answer": "No. Y is completely determined by X.",
    "number": 35
  },
  "Conditional expectation": {
    "heading": "Predict by group",
    "description": "Half the population belongs to each of two groups, with conditional means 2 and 6.",
    "rows": [
      [
        "Group A",
        "2"
      ],
      [
        "Group B",
        "6"
      ],
      [
        "Population mean",
        "4"
      ]
    ],
    "formula": "\\mathbb E[\\mathbb E[Y\\mid G]]=0.5(2)+0.5(6)=4",
    "question": "Is the conditional mean a random variable?",
    "answer": "Yes, as a function of the random group G.",
    "number": 36
  },
  "Conditional variance and mixture models": {
    "heading": "Within and between uncertainty",
    "description": "Two equally likely groups have means 2 and 6 and within-group variances both 1.",
    "rows": [
      [
        "Mean within-group variance",
        "1"
      ],
      [
        "Variance of group means",
        "4"
      ],
      [
        "Total variance",
        "5"
      ]
    ],
    "formula": "\\operatorname{Var}(Y)=\\mathbb E[\\operatorname{Var}(Y\\mid G)]+\\operatorname{Var}(\\mathbb E[Y\\mid G])",
    "question": "Which component is lost by looking only at within-group variance?",
    "answer": "Variation between group means.",
    "number": 37
  },
  "Transformations of one random variable": {
    "heading": "Change a random variable",
    "description": "Let X be uniform on (0,1) and Y=X².",
    "rows": [
      [
        "X=0.25",
        "Y=0.0625"
      ],
      [
        "X=0.5",
        "Y=0.25"
      ],
      [
        "X=1",
        "Y=1"
      ]
    ],
    "formula": "F_Y(y)=P(X\\le\\sqrt y)=\\sqrt y,\\quad 0<y<1",
    "question": "Is Y uniform?",
    "answer": "No. Its CDF is square root of y, not y.",
    "number": 38
  },
  "Sums of random variables": {
    "heading": "Convolution counts pairs",
    "description": "Add two independent fair Bernoulli variables.",
    "rows": [
      [
        "Sum 0",
        "0.25"
      ],
      [
        "Sum 1",
        "0.5"
      ],
      [
        "Sum 2",
        "0.25"
      ]
    ],
    "formula": "p_{X+Y}(s)=\\sum_x p_X(x)p_Y(s-x)",
    "question": "Why does the middle mass have two terms?",
    "answer": "Two pairs, (0,1) and (1,0), contribute.",
    "number": 39
  },
  "Multivariate transformations and Jacobians": {
    "heading": "Change coordinates",
    "description": "Set U=X+Y and V=X/(X+Y) for X,Y>0.",
    "rows": [
      [
        "Original X,Y",
        "positive quadrant"
      ],
      [
        "New U",
        "positive"
      ],
      [
        "New V",
        "between 0 and 1"
      ]
    ],
    "formula": "x=uv,\\quad y=u(1-v),\\quad \\lvert J\\rvert=u",
    "question": "Why is the Jacobian required?",
    "answer": "It accounts for how the transformation changes area.",
    "number": 40
  },
  "Order statistics": {
    "heading": "Minimum and maximum",
    "description": "Take two independent uniforms on (0,1). At threshold 0.5, compare the extremes.",
    "rows": [
      [
        "Both at most 0.5",
        "0.25"
      ],
      [
        "At least one at most 0.5",
        "0.75"
      ],
      [
        "Neither at most 0.5",
        "0.25"
      ]
    ],
    "formula": "F_{\\max}(x)=x^2,\\qquad F_{\\min}(x)=1-(1-x)^2",
    "question": "Which is stochastically smaller?",
    "answer": "The minimum; its CDF is larger at each interior threshold.",
    "number": 41
  },
  "Markov, Chebyshev and Jensen inequalities": {
    "heading": "Bounds without the full law",
    "description": "A nonnegative variable has mean 10; another variable has mean 10 and variance 4.",
    "rows": [
      [
        "Markov P(X≥20)",
        "≤0.5"
      ],
      [
        "Chebyshev P(abs(Y−10)≥4)",
        "≤0.25"
      ],
      [
        "Bounds",
        "Not necessarily exact"
      ]
    ],
    "formula": "P(\\lvert Y-10\\rvert\\ge4)\\le\\frac4{16}=0.25",
    "question": "Can the true probability be much smaller than the bound?",
    "answer": "Yes. Bounds need not be tight for a given distribution.",
    "number": 42
  },
  "Modes of convergence": {
    "heading": "Convergence is not one concept",
    "description": "A deterministic sequence X_n=1/n tends to 0.",
    "rows": [
      [
        "n=10",
        "0.1"
      ],
      [
        "n=100",
        "0.01"
      ],
      [
        "n=1000",
        "0.001"
      ]
    ],
    "formula": "\\mathbb E[\\lvert X_n-0\\rvert^2]=1/n^2\\to0",
    "question": "Which modes hold in this example?",
    "answer": "Almost sure, in probability, in distribution, and mean square convergence.",
    "number": 43
  },
  "Laws of large numbers": {
    "heading": "Averages stabilise",
    "description": "For independent Bernoulli(0.5) trials, the sample mean has variance 0.25/n.",
    "rows": [
      [
        "n=10",
        "0.025"
      ],
      [
        "n=100",
        "0.0025"
      ],
      [
        "n=1000",
        "0.00025"
      ]
    ],
    "formula": "\\operatorname{Var}(\\bar X_n)=\\frac{0.25}{n}",
    "question": "Does this guarantee every realised sample mean gets closer monotonically?",
    "answer": "No. The concentration increases, but an individual path may fluctuate.",
    "number": 44
  },
  "Central limit theorem": {
    "heading": "Standardise before taking a limit",
    "description": "A sum of independent Bernoulli(0.5) trials has mean n/2 and variance n/4.",
    "rows": [
      [
        "n=4",
        "mean 2, SD 1"
      ],
      [
        "n=16",
        "mean 8, SD 2"
      ],
      [
        "n=64",
        "mean 32, SD 4"
      ]
    ],
    "formula": "Z_n=\\frac{S_n-n/2}{\\sqrt{n/4}}\\Rightarrow N(0,1)",
    "question": "Does the CLT say the original Bernoulli observations become normal?",
    "answer": "No. It concerns the standardised sum or mean.",
    "number": 45
  },
  "Sampling distributions": {
    "heading": "Sampling uncertainty",
    "description": "Independent observations have population standard deviation 12.",
    "rows": [
      [
        "n=9",
        "SE 4"
      ],
      [
        "n=36",
        "SE 2"
      ],
      [
        "n=144",
        "SE 1"
      ]
    ],
    "formula": "\\operatorname{SE}(\\bar X)=\\frac{12}{\\sqrt n}",
    "question": "How much larger must n be to halve SE?",
    "answer": "Four times larger.",
    "number": 46
  },
  "Monte Carlo probability and uncertainty": {
    "heading": "Monte Carlo error",
    "description": "Estimate probability 0.25 using independent Bernoulli simulations.",
    "rows": [
      [
        "N=100",
        "SE≈0.0433"
      ],
      [
        "N=400",
        "SE≈0.0217"
      ],
      [
        "N=1600",
        "SE≈0.0108"
      ]
    ],
    "formula": "\\operatorname{SE}(\\hat p)=\\sqrt{p(1-p)/N}",
    "question": "What does quadrupling simulations do?",
    "answer": "It halves the theoretical Monte Carlo standard error.",
    "number": 47
  },
  "Integrated probability modelling": {
    "heading": "Integrate a probability model",
    "description": "Hypothetical screening: two equally likely groups have prevalence 0.1 and 0.3. Sensitivity is 0.9 and false-positive rate 0.1 in both.",
    "rows": [
      [
        "Overall prevalence",
        "0.2"
      ],
      [
        "True positive probability",
        "0.18"
      ],
      [
        "False positive probability",
        "0.08"
      ]
    ],
    "formula": "P(D\\mid +)=\\frac{0.18}{0.18+0.08}=\\frac9{13}",
    "question": "Why combine group probabilities before conditioning on a positive test?",
    "answer": "The target is the marginal predictive probability in the whole population.",
    "number": 48
  }
};
const formattedBodies:Record<string,string> = {
  "74ae55aae054f08a9311f895b9b51868b177a02d0f932fe300d604e5958affbd": "Probability is the mathematical language of uncertainty. It does not begin with a formula for a fraction, but with a decision about what is being observed, what can happen, and which distinctions matter.\n\nSuppose a researcher follows a participant until the participant experiences an event, leaves the study, or reaches the end of observation. The measured quantity may be the recorded follow-up time; the underlying scientific quantity may instead be the time until disease onset.\n\nThese are not necessarily the same. Before calculating any probability, one must specify the experiment and the observation mechanism.\n\nA **random experiment** is a procedure for which the result is not known in advance under the model. Randomness does not necessarily mean that the physical system is intrinsically unpredictable.\n\nIt can represent sampling variation, limited information, measurement uncertainty or an idealisation of a complex mechanism. The probability model describes uncertainty relative to the information and assumptions available.\n\nBy the end of this chapter, you should be able to construct sample spaces at an appropriate resolution; distinguish outcomes from events; translate statements into set notation; analyse set operations and partitions; recognise countable and uncountable spaces; and explain why a list of possibilities is not yet a probability model. You should already know elementary algebra and basic set membership. No calculus is required for this lesson.\n\nA useful habit is to write an experiment in three lines: (i) the observation protocol, including stopping rule; (ii) the set of possible elementary outcomes; (iii) the event of interest, expressed as a subset. Later we will add a fourth line specifying the probability measure.\n\nThis habit prevents many errors that arise in inference, clinical trial design and simulation.",
  "782ad568d80319665c5a9bcd9bf751eb9f6b307f3c2a154bcdb3e9025e529b0b": "An outcome, denoted by $\\omega$, is one elementary result at the resolution chosen for the experiment. The **sample space** $\\Omega$ is a nonempty set containing all possible elementary outcomes under that model.\n\nOutcomes are elements, so we write $\\omega\\in\\Omega$. An event is a set of outcomes, so we write $A\\subseteq\\Omega$. The event occurs precisely when the observed outcome belongs to $A$.\n\nFor a single toss of a coin, $\\Omega=\\{H,T\\}$ is a natural model if only the upper face is observed. A model of a physical toss might include the rare possibility of landing on an edge; a model of an electronic generator might describe only two bits.\n\nThe space reflects the experiment, not a universal property of coins. When modelling two consecutive tosses, the ordered outcomes are\n\n$$\n\\Omega=\\{(H,H),(H,T),(T,H),(T,T)\\}.\n$$\n\nThe order matters if the event refers to the first toss. The event of exactly one head is $A=\\{(H,T),(T,H)\\}$. The event that the first toss is a head is $B=\\{(H,H),(H,T)\\}$. These two events are not mutually exclusive because their intersection contains $(H,T)$.\n\nWe can also observe only the number of heads. The reduced space is then $\\{0,1,2\\}$. This is a legitimate description of the observed count, but it is not the same experiment as observing the ordered pair.\n\nIn particular, the middle value has two preimages in the original space. Under two independent fair tosses the induced probabilities are $1/4,1/2,1/4$, not three equal probabilities.\n\nFairness and independence are assumptions introduced in specifying the distribution; neither is encoded by the braces in the sample space.\n\n### Finite, countably infinite and uncountable spaces\n\nA finite space has $n$ elements for some positive integer $n$. A countably infinite space can be listed as a sequence indexed by the positive integers.\n\nFor example, an experiment that records the number of attempts until a success has the potential outcomes $1,2,3,\\ldots$ together with an additional outcome $\\infty$ if no success ever occurs. Whether the latter outcome has probability zero depends on the model.\n\nOmitting it prematurely may conceal an important modelling assumption.\n\nAn uncountable space cannot be enumerated by the integers. A continuously measured arrival time might have $\\Omega=[0,\\infty)$; a measured temperature might be modelled on an interval of real values.\n\nA pair of coordinates may be represented in $\\mathbb R^2$. In practice, instruments round measurements, and a continuous space is often an idealisation of the latent quantity rather than the displayed reading.\n\nThe difference is important: a recorded value of 20.0 seconds could represent the interval $[19.95,20.05)$ under a specified rounding convention. Boundary conventions should be declared rather than silently assumed.",
  "b5c44ba4c76a0ffb83d5bd0921dc065deb61114ab1d65f72adf353cbf61ee3df": "The empty set $\\varnothing$ is the impossible event in the model. The full sample space $\\Omega$ is the certain event. For events $A$ and $B$, the union $A\\cup B$ consists of outcomes in at least one event; the intersection $A\\cap B$ consists of outcomes in both.\n\nThe complement $A^c=\\Omega\\setminus A$ consists of outcomes not in $A$. The difference $A\\setminus B=A\\cap B^c$ consists of outcomes in $A$ but not $B$.\n\nThe symmetric difference $A\\triangle B=(A\\setminus B)\\cup(B\\setminus A)$ represents exactly one of the two events occurring.\n\nHere, \"or\" is inclusive unless explicitly qualified. A statement such as \"exactly one\" means symmetric difference, not union. Likewise, \"not both\" is the complement of the intersection and differs from \"neither,\" the complement of the union.\n\nThe following membership table serves as an exact visual representation of the four disjoint regions that two events determine.\n\n| In A? | In B? | Region | In union? | In intersection? | In symmetric difference? |\n|---|---|---|---|---|---|\n| No | No | $A^c\\cap B^c$ | No | No | No |\n| No | Yes | $A^c\\cap B$ | Yes | No | Yes |\n| Yes | No | $A\\cap B^c$ | Yes | No | Yes |\n| Yes | Yes | $A\\cap B$ | Yes | Yes | No |\n\nNotice that every elementary outcome belongs to exactly one row, even if one or more regions happen to be empty. This four-region decomposition is a valuable tool for checking event identities and eventually deriving formulas for probability.\n\nThe relation $A\\subseteq B$ means that whenever $A$ occurs, $B$ occurs. It does not mean that $B$ must imply $A$. Events are **disjoint**, also called mutually exclusive, when $A\\cap B=\\varnothing$.\n\nEvents are exhaustive if their union is $\\Omega$. Two events can be disjoint without being exhaustive, or exhaustive without being disjoint.\n\nA partition is a collection of nonempty, pairwise disjoint events whose union is $\\Omega$. Partitions provide mutually exclusive descriptions of every possible outcome and are fundamental to the law of total probability developed in the next module.",
  "6ad23775f525a4e0b20b92148f6b5bb632b6280d75cca7a99e7b288240bde2be": "To prove that two sets are equal, prove that each is contained in the other, or show that an arbitrary element belongs to one exactly when it belongs to the other. For example, the distributive law states\n\n$$\nA\\cap(B\\cup C)=(A\\cap B)\\cup(A\\cap C).\n$$\n\nTake $\\omega\\in A\\cap(B\\cup C)$. Then $\\omega\\in A$ and at least one of $\\omega\\in B$ or $\\omega\\in C$ holds. Therefore $\\omega$ lies in $A\\cap B$ or $A\\cap C$.\n\nThis proves inclusion from left to right. Conversely, membership in $A\\cap B$ or $A\\cap C$ implies membership in $A$ and in $B\\cup C$. The reverse inclusion follows. The argument does not require any numerical probability assumptions.\n\nFor arbitrary events $A$ and $B$, the union admits the disjoint decomposition\n\n$$\nA\\cup B=(A\\setminus B)\\;\\dot\\cup\\;(B\\setminus A)\\;\\dot\\cup\\;(A\\cap B),\n$$\n\nwhere $\\dot\\cup$ denotes a disjoint union. To establish this equality, consider the three possible membership patterns consistent with belonging to at least one event.\n\nEach belongs to one region and no outcome belongs to two different regions. This identity will later explain the subtraction of overlap in probability formulas.\n\nFor a finite space of $n$ elements, the **power set** $\\mathcal P(\\Omega)$ is the set of all subsets of $\\Omega$. Its cardinality is $2^n$. To prove the formula, fix an ordering $\\omega_1,\\ldots,\\omega_n$.\n\nA subset is completely determined by a binary vector of length $n$: entry $i$ is 1 if $\\omega_i$ is included and 0 otherwise. Conversely every binary vector defines exactly one subset.\n\nThe correspondence is bijective and there are two choices at each of $n$ positions, giving $2^n$ possibilities. It counts events, not elementary outcomes.\n\nThere are eight events in a three-element space, including the empty event and the full space.\n\nIn infinite settings, treating every arbitrary subset as a measurable event may be mathematically inappropriate. The next chapter introduces a family $\\mathcal F$ of measurable events, closed under the operations needed for probability.\n\nFor most finite introductory problems we can use the whole power set without difficulty.",
  "612aa6e82a270c6992e30158364d2fc8824df0a49013bb035ecd605128e21e2b": "**Example 1 — Two recorded responses.** Two participants each answer yes or no, with order retained. Write $\\Omega=\\{YY,YN,NY,NN\\}$. Let $A$ be at least one yes, $B$ be exactly one yes.\n\nThen $A=\\{YY,YN,NY\\}$ and $B=\\{YN,NY\\}$. Thus $B\\subset A$, $A\\setminus B=\\{YY\\}$ and $A^c=\\{NN\\}$. The complement of exactly one yes includes both $YY$ and $NN$.\n\nIt is not simply no yes. No probability has been calculated: the joint distribution of the responses is not specified.\n\n**Example 2 — Two distinguishable dice.** With one red and one blue die, $\\Omega=\\{1,\\ldots,6\\}^2$. The event $S$ that their sum equals 8 contains $(2,6),(3,5),(4,4),(5,3),(6,2)$, whereas the event $D$ of equal faces contains six pairs $(i,i)$.\n\nTheir intersection is $\\{(4,4)\\}$. Their union contains $5+6-1=10$ outcomes. Under a model of independent fair dice, each pair has mass $1/36$, so $P(S\\cup D)=10/36=5/18$.\n\nIf the dice are dependent, fairness of each die alone does not justify assigning equal mass to the pairs.\n\n**Example 3 — A stopping rule.** Toss a coin until the first head or until three tosses have occurred. The outcome strings are $H,TH,TTH,TTT$.\n\nThe strings have different lengths because the observation stops on success. Including $HTT$ as an outcome would violate the protocol. The event of success within two tosses is $\\{H,TH\\}$.\n\nUnder independent fair tosses, the four outcome probabilities are $1/2,1/4,1/8,1/8$ respectively. Their sum is one, and success within two has probability $3/4$.\n\nCounting two successful strings out of four would give the wrong answer. This is an important example of why the sample space is not automatically uniform.\n\n**Example 4 — Continuous intervals.** Let $\\Omega=[0,10]$ represent a time in minutes. Let $A=[2,7]$ and $B=(5,9]$. Then $A\\cap B=(5,7]$, $A\\cup B=[2,9]$, $A\\setminus B=[2,5]$, and $A^c=[0,2)\\cup(7,10]$.\n\nExplicit brackets identify whether endpoints are included. Under a continuous uniform model on this interval, probability is interval length divided by 10, so the intersection has probability $2/10$.\n\nUnder a model assigning positive point mass to 5 or 7, endpoint inclusion could alter the answer.\n\n**Example 5 — Categories and partitions.** A study records whether a diagnostic result is positive, negative or indeterminate and whether the reference outcome is present or absent. The six possible ordered category pairs form a sample space.\n\nThe three events defined by the diagnostic category partition that space. The two reference-outcome events form another partition. Combining their intersections gives six disjoint cells.\n\nAggregating to only positive/negative without specifying how indeterminate results are handled changes the observation model. Before estimating test performance, the investigator must decide what denominator is appropriate and document any exclusion or recoding.",
  "378cb63c3fadb8ea47a09549ad60a2e43f2197bc611240815b71767f7cb67f8c": "For small finite spaces, exhaustive enumeration provides a transparent computational check on event algebra. The following standard-library Python example builds all ordered die pairs, creates event sets and verifies the disjoint-region identity.\n\nNo random simulation or external package is required. The result is exact under the uniform model, not an estimated probability.\n\n```python\nfrom itertools import product\nfrom fractions import Fraction\n\nomega = set(product(range(1, 7), repeat=2))\na = {x for x in omega if sum(x) == 8}\nb = {x for x in omega if x[0] == x[1]}\nregions = [a-b, b-a, a & b]\nassert sum(map(len, regions)) == len(a | b)\nassert len(a | b) == 10\nprint(len(omega), len(a), len(b), len(a & b))\nprint(Fraction(len(a | b), len(omega)))\n```\n\nThe expected first line is `36 5 6 1`; the second is `5/18`. The set operations implement the mathematical definitions directly. To extend the example, replace the sum event with the event that the sum is prime and compute the intersection with doubles.\n\nA more advanced extension attaches a weight to each ordered pair and sums weights rather than counting outcomes. That would allow nonuniform distributions.\n\nExact enumeration scales poorly when the space grows exponentially, so later chapters introduce counting formulas and Monte Carlo methods. It is also essential that the program enumerate the intended elementary outcomes: correct code cannot repair an incorrectly specified experiment.",
  "a3d3387dc81597476a714af37970d55e4f6d8b4de46a43dff8d6421974dfdc96": "1. The space is $\\{HHH,HHT,HTH,HTT,THH,THT,TTH,TTT\\}$. The event $A$ contains $HHH,HHT,HTH,THH$, and $B=\\{HHT,HTT,THT,TTT\\}$. Therefore $A\\cap B=\\{HHT\\}$, $A\\setminus B=\\{HHH,HTH,THH\\}$, and $A^c=\\{HTT,THT,TTH,TTT\\}$. Check membership by counting heads first and checking the final character second.\n2. The full space is $\\{1,2,3,4,5,6\\}$. The reduced space is $\\{\\text{odd},\\text{even}\\}$, and the map sends 1,3,5 to odd and 2,4,6 to even. For a fair die each fibre contains three outcomes of equal mass, yielding probability $1/2$ for both categories. For an unfair die equality is not automatic.\n3. Neither: $\\{6\\}$; only $B$: $\\{5\\}$; only $A$: $\\{1,2\\}$; both: $\\{3,4\\}$. Symmetric difference is $\\{1,2,5\\}$. The four regions cover the space and are disjoint.\n4. An element belongs to the left-hand set exactly when it belongs to $A$, does not belong to $B$, and does not belong to $C$. These are precisely the simultaneous conditions for belonging to $A\\setminus B$ and $A\\setminus C$. Thus the sets are equal.\n5. The strings are $F,SF,SS$. Their probabilities are $0.2$, $0.8(0.2)=0.16$ and $0.8^2=0.64$. They sum to 1. Reaching two successes is the event $\\{SS\\}$, with probability 0.64. Equal weighting of the three strings would contradict the trial model.\n6. Intersection $[4,8]$, union $(1,10)$, $B\\setminus A=(8,10)$, complement $[0,4)\\cup[10,12]$. The point 8 belongs to both sets and therefore not to the difference.\n7. Label the four elements 1 through 4. The pairs are 12,13,14,23,24,34. There are $4\\cdot3/2=6$, since order is irrelevant and each pair is counted twice by ordered selection. The pairs overlap, for instance 12 and 13 contain 1, so they are not a partition.\n8. A useful space is $\\{(k,c):k\\in\\mathbb N_0, c\\in\\{\\text{complete},\\text{interrupted}\\}\\}$, where $k$ counts observed defects rather than necessarily all defects. The relevant event is $(0,\\text{complete})$ when asking for the joint probability. For a probability conditional on full inspection, the denominator is the probability of completion. Either requires a model or data about inspection and defect counts. Interrupted inspections cannot silently be treated as defect-free.\n\n**Mastery check:** Explain why outcomes are elements but events are subsets, why a reduced sample space can change the distribution, and why disjointness is not the same as exhaustiveness. Avoid saying \"all outcomes are equally likely\" without a model.\n\nFurther reading: Sheldon Ross, *A First Course in Probability*, introductory combinatorics and sample-space chapters; Joseph Blitzstein and Jessica Hwang, *Introduction to Probability*, probability and counting foundations. Consult the edition available to you; pagination is not assumed here.",
  "743de29ecdeb082cb902724eb4ae769b6de3c53408c0fdce3b9c76fdf9d6019c": "In elementary examples, probability is sometimes introduced as the number of favourable outcomes divided by the number of possible outcomes. This works in a finite model with equally likely outcomes, but fails as a general definition.\n\nIf a biased coin lands heads with probability 0.7, there are still two possible outcomes. If a lifetime is measured on a continuous scale, there are uncountably many possible times, and neither the numerator nor the denominator of an outcome-counting fraction is meaningful.\n\nWe therefore need a definition that accommodates finite, countably infinite and continuous probability models.\n\nA probability measure assigns a number to each measurable event in a consistent way. Its mathematical properties are consequences of a small collection of axioms, not separate rules to memorise.\n\nThe axioms impose logical consistency: mutually exclusive alternatives add, the total mass is one, and probabilities cannot be negative. They do not determine which measure describes a particular scientific situation; that is a modelling decision.\n\nThe fair coin, biased coin and deterministic coin are all legitimate mathematical measures on the same two-outcome space.\n\nThis chapter develops the probability space, sigma-algebra, countable additivity, monotonicity, continuity of probability and null events. By the end, you should be able to construct finite and countable measures, prove fundamental identities, recognise the significance of the measurable-event family, and reason rigorously about infinite sequences of events.\n\nThe material assumes the set algebra of L01; infinite sums and limits are introduced as required. Formal measure-theoretic construction of Lebesgue measure is beyond the scope of this chapter, but the precise axioms prepare you for later work in advanced probability and statistical inference.",
  "5dae7827e76c87503a75c1052e12452fdd058b4e5efbb4fb37d11ad22ba24193": "A probability space consists of a triple $(\\Omega,\\mathcal F,P)$. Here $\\Omega$ is a nonempty sample space, $\\mathcal F$ is a sigma-algebra of subsets of $\\Omega$, and $P$ is a probability measure on $\\mathcal F$.\n\nA family $\\mathcal F$ is a sigma-algebra when it satisfies three closure requirements:\n\n1. $\\Omega\\in\\mathcal F$.\n2. If $A\\in\\mathcal F$, then $A^c\\in\\mathcal F$.\n3. If $A_1,A_2,\\ldots\\in\\mathcal F$, then $\\bigcup_{i=1}^{\\infty} A_i\\in\\mathcal F$.\n\nThe first two immediately imply $\\varnothing\\in\\mathcal F$. Finite unions follow by completing a finite list with empty sets. Countable intersections follow from complements and De Morgan's identity:\n\n$$\n\\bigcap_{i=1}^{\\infty} A_i=\\left(\\bigcup_{i=1}^{\\infty} A_i^c\\right)^c.\n$$\n\nConsequently differences and symmetric differences of measurable events are also measurable. These closure rules ensure that common logical combinations of events can themselves be assigned probabilities.\n\nThey do not require closure under arbitrary uncountable unions. This distinction becomes essential on real-valued sample spaces.\n\nThe smallest sigma-algebra is $\\{\\varnothing,\\Omega\\}$. It can distinguish only certainty and impossibility. The largest is the power set $\\mathcal P(\\Omega)$.\n\nOn a finite space, every partition induces a sigma-algebra by taking all unions of partition cells. Consider $\\Omega=\\{1,2,3,4\\}$ and the partition $\\{\\{1,2\\},\\{3,4\\}\\}$. The induced family is\n\n$$\n\\mathcal F=\\{\\varnothing,\\{1,2\\},\\{3,4\\},\\Omega\\}.\n$$\n\nIt cannot distinguish outcome 1 from outcome 2. Assigning a value to $P(\\{1\\})$ is not meaningful in this model because the singleton is not an event in $\\mathcal F$.\n\nThis is different from assigning the singleton probability zero. If we need to resolve all four outcomes, we use the larger power set and specify a measure on it.\n\nGiven a collection $\\mathcal C$ of subsets, the sigma-algebra generated by $\\mathcal C$, written $\\sigma(\\mathcal C)$, is the smallest sigma-algebra containing that collection. It exists because the intersection of any family of sigma-algebras on the same space is itself a sigma-algebra, and the power set is one member of the family of sigma-algebras containing $\\mathcal C$.\n\nOn the real line, the Borel sigma-algebra is generated by open intervals (equivalently, by the half-lines $(-\\infty,x]$). It contains intervals and their countable logical combinations.\n\nStandard continuous probability distributions can be defined on this family. We do not need to assign probabilities to all imaginable subsets of the real line.\n\nThe choice of sigma-algebra is a mathematical description of which distinctions our probability measure can make.",
  "cb939c7f9b8c3c61dd523fec6fcd0ed7a11fcb094e07baa09d936f1e2c5685e1": "A probability measure is a function $P:\\mathcal F\\to[0,1]$ with the following properties:\n\n**Nonnegativity.** For every event $A$, $P(A)\\geq0$.\n\n**Normalisation.** $P(\\Omega)=1$.\n\n**Countable additivity.** For any sequence of pairwise disjoint measurable events $A_1,A_2,\\ldots$,\n\n$$\nP\\left(\\bigcup_{i=1}^{\\infty} A_i\\right)=\\sum_{i=1}^{\\infty}P(A_i).\n$$\n\nThe nonnegative series on the right has a well-defined limit. It cannot exceed one because it equals the probability of the union. Some formulations initially define $P$ with values in $[0,\\infty)$ and derive the upper bound; either formulation gives the same concept.\n\nOn a finite space with singleton outcomes $\\omega_1,\\ldots,\\omega_n$, choose weights $p_i\\geq0$ with $\\sum_i p_i=1$. Define\n\n$$\nP(A)=\\sum_{i:\\omega_i\\in A}p_i.\n$$\n\nNonnegativity and normalisation are immediate. If events are disjoint, no outcome contributes to two event sums, so additivity follows. On a countable space the same construction works with an absolutely convergent series of nonnegative masses.\n\nThe uniform finite model is the special case $p_i=1/n$, giving $P(A)=|A|/n$. It is not a separate axiom.\n\nFor a continuous uniform distribution on $[0,1]$, the probability of an interval is its length; more generally $P(A)$ is the Lebesgue measure of measurable $A\\subseteq[0,1]$. The existence of a countably additive length measure is a standard theorem of measure theory, not something established merely by declaring all intervals to have probabilities.\n\nLater, when a nonnegative integrable density $f$ has integral one, the general construction will be $P(A)=\\int_A f(x)\\,dx$. Integration supplies the required nonnegativity and countable additivity over measurable sets.\n\nIn this chapter the emphasis is on properties shared by all these constructions.",
  "8d2015ad552c3f1cf0150fa2ffc9e6862198ae73ed0ed141ea69f93a85f988ab": "**Empty set.** Apply countable additivity to $\\Omega,\\varnothing,\\varnothing,\\ldots$. If $P(\\varnothing)$ were positive, the sum would diverge, contradicting normalisation.\n\nTherefore $P(\\varnothing)=0$. Equivalently, finite additivity follows once the empty set has zero mass, by padding any finite sequence with empty sets.\n\n**Complement rule.** Since $\\Omega=A\\dot\\cup A^c$, finite additivity gives $1=P(A)+P(A^c)$. Rearranging,\n\n$$\nP(A^c)=1-P(A).\n$$\n\n**Monotonicity.** Suppose $A\\subseteq B$. Then $B=A\\dot\\cup(B\\setminus A)$, so $P(B)=P(A)+P(B\\setminus A)\\geq P(A)$. In particular $P(A)\\leq P(\\Omega)=1$. Note that strict inclusion need not imply a strictly larger probability: the difference could have probability zero.\n\n**Difference rule.** The same disjoint decomposition yields $P(B\\setminus A)=P(B)-P(A)$ whenever $A\\subseteq B$. Without nesting, use $P(B\\setminus A)=P(B)-P(A\\cap B)$ instead.\n\n**Two-event addition.** Decompose $A\\cup B=A\\dot\\cup(B\\setminus A)$. Hence\n\n$$\nP(A\\cup B)=P(A)+P(B)-P(A\\cap B).\n$$\n\nNo independence assumption is involved. If the events are disjoint, the intersection is empty, so the subtraction term vanishes.\n\n**Countable subadditivity (union bound).** For any events $A_i$, define $B_1=A_1$ and $B_n=A_n\\setminus\\bigcup_{i=1}^{n-1}A_i$ for $n\\geq2$. The $B_i$ are pairwise disjoint, $B_i\\subseteq A_i$, and their union equals the union of the original events: every outcome in the union has a first index at which it occurs. Countable additivity and monotonicity therefore give\n\n$$\nP\\left(\\bigcup_{i=1}^{\\infty}A_i\\right)=\\sum_iP(B_i)\\leq\\sum_iP(A_i).\n$$\n\nThis proof illustrates a central technique in probability: replace overlapping sets by disjoint increments. The bound is useful even if intersections are unknown. When the sum exceeds one, the upper bound can be sharpened to the smaller of one and the sum.",
  "77cf7f78a8c78d1a7f5c4e6ae305a3c36b5e8c0bd56a774820d4ab65c79b04ed": "Write $A_n\\uparrow A$ when $A_n\\subseteq A_{n+1}$ for every $n$ and $A=\\bigcup_n A_n$. Define the disjoint increments $D_1=A_1$ and $D_n=A_n\\setminus A_{n-1}$ for $n\\geq2$.\n\nFor each $n$, $A_n=\\dot\\bigcup_{k=1}^nD_k$, whereas $A=\\dot\\bigcup_{k=1}^{\\infty}D_k$. Applying finite and countable additivity,\n\n$$\nP(A_n)=\\sum_{k=1}^nP(D_k)\\longrightarrow\\sum_{k=1}^{\\infty}P(D_k)=P(A).\n$$\n\nThis is **continuity from below**. It legitimises approximating a complicated event by an increasing sequence of simpler events. The proof uses countable additivity, not merely the rule for two disjoint events.\n\nWrite $A_n\\downarrow A$ when $A_{n+1}\\subseteq A_n$ and $A=\\bigcap_n A_n$. Then $A_n^c\\uparrow A^c$. The complement rule and continuity from below imply\n\n$$\n\\lim_nP(A_n)=1-\\lim_nP(A_n^c)=1-P(A^c)=P(A).\n$$\n\nThis is **continuity from above**. The normalisation to finite total mass matters; for general infinite measures an additional finite-measure condition is needed for this direction.\n\nNow consider a continuous uniform model on $[0,1]$. For $x=1/2$, the decreasing intervals $A_n=[1/2-1/(2n),1/2+1/(2n)]$ have probability $1/n$.\n\nTheir intersection is the singleton $\\{1/2\\}$. Continuity from above gives probability zero to that singleton. But $1/2$ is a possible outcome, not an element excluded from the space.\n\nA **null event** has probability zero; it need not be empty. An event with probability one is said to occur **almost surely**; it need not contain every outcome.\n\nFor example, $[0,1]\\setminus\\{1/2\\}$ has probability one yet excludes a possible outcome. In the same model every singleton has probability zero, but the uncountable union of all singletons is the full interval with probability one.\n\nCountable additivity applies to countable disjoint unions only. A countable union of null events, by contrast, is null by the union bound. Thus the rational numbers in $[0,1]$ have probability zero in the uniform continuous model.",
  "9cfd78f04b1ef871ad01278a531af27398f597876946c126b18ab6db1ff4348d": "**Example 1 — A nonuniform finite model.** On $\\{1,2,3,4\\}$ assign $p_i=i/10$. The weights sum to one. Let $A=\\{1,3\\}$ and $B=\\{3,4\\}$. Then $P(A)=0.4$, $P(B)=0.7$, $P(A\\cap B)=0.3$, so $P(A\\cup B)=0.8$.\n\nCounting three of four outcomes would give 0.75, an incorrect value under this measure. The complement of the union is $\\{2\\}$, which has mass 0.2, confirming the result.\n\n**Example 2 — A countable measure.** Let $\\Omega=\\{1,2,\\ldots\\}$ and $p_n=2^{-n}$. The geometric series sums to one. The probability of an even outcome is $\\sum_{k=1}^{\\infty}2^{-2k}=(1/4)/(1-1/4)=1/3$.\n\nThe probability of an odd outcome is $2/3$. For $A_m=\\{1,\\ldots,m\\}$, the finite geometric sum gives $P(A_m)=1-2^{-m}\\uparrow1$. This concretely demonstrates continuity from below.\n\nThe probability of an outcome greater than $m$ is $2^{-m}$, not zero at any finite $m$.\n\n**Example 3 — Uniform on a countably infinite space?** Suppose every positive integer receives the same mass $p$. If $p>0$, the partial sum $np$ eventually exceeds one; if $p=0$, countable additivity assigns mass zero to the full space.\n\nBoth contradict normalisation. There is no countably additive uniform probability measure on the positive integers assigning equal mass to each singleton.\n\nA bounded integer uniform distribution is perfectly valid, but taking its support to infinity does not produce an equally weighted probability distribution on all integers.\n\n**Example 4 — Bounds without dependence information.** Let $P(A)=0.7$ and $P(B)=0.6$. Because $A\\cap B\\subseteq A,B$, its probability is at most 0.6.\n\nBecause $P(A\\cup B)\\leq1$, its probability is at least $0.7+0.6-1=0.3$. The intersection can therefore lie anywhere from 0.3 to 0.6. Both extremes are feasible: assign the four membership-region masses $0.3,0.4,0.3,0$ (both, only A, only B, neither) for the lower extreme; assign $0.6,0.1,0,0.3$ for the upper. The marginal probabilities do not identify the joint distribution.\n\n**Example 5 — A reliability bound.** In a system of four components, suppose the probability of component failure during a period is at most 0.015 for each component. Regardless of dependence, the probability of at least one failure is at most $4(0.015)=0.06$.\n\nIf system failure requires at least one component failure, the system failure probability is also at most 0.06. This is a conservative guarantee, not an exact system reliability calculation.\n\nIf component failures are mutually exclusive, the union probability is the sum of the component probabilities. If all failures occur together, the union probability can be far smaller. A model of dependence is required to narrow the bound.",
  "e7108e826c61b561abdd37b7d812090ecec9be6a6858d7e182fe0fda92e5134b": "The code below uses exact rational arithmetic to check the finite model and the finite approximation to the infinite geometric measure. Observe that truncating the support at $m$ without renormalising produces a sub-probability mass $1-2^{-m}$; the missing tail must be accounted for.\n\nRenormalising the first $m$ terms would define a different conditional distribution.\n\n```python\nfrom fractions import Fraction as F\np = {i: F(i, 10) for i in range(1, 5)}\na, b = {1, 3}, {3, 4}\nprob = lambda event: sum((p[i] for i in event), F(0))\nassert prob(a | b) == prob(a) + prob(b) - prob(a & b)\nfor m in (1, 2, 4, 8):\n    partial = sum((F(1, 2**n) for n in range(1, m+1)), F(0))\n    assert partial == 1-F(1, 2**m)\n    print(m, partial, 1-partial)\n```\n\nExpected rows: `1 1/2 1/2`, `2 3/4 1/4`, `4 15/16 1/16`, `8 255/256 1/256`. Plotting the partial sums against $m$ would reveal a rapidly increasing curve with horizontal limit one.\n\nThe exact residual gives a mathematical truncation error bound, stronger than relying on an apparent numerical convergence. In practical algorithms, floating-point sums can round a small positive tail to zero; this is numerical precision loss, not proof that the true probability is zero.",
  "800cbf376ea1cb8d7b4686e1dbb0eb1dfcd0e8b6512293cc485ede24f6cfde47": "1. The complement of $\\{a\\}$ is $\\{b\\}$, which is absent. Adding it produces the power set, which is closed under complements and arbitrary unions on this finite space.\n2. Even has mass $0.2+0.4=0.6$, greater than 2 has mass $0.3+0.4=0.7$, intersection $\\{4\\}$ has mass 0.4, union $\\{2,3,4\\}$ has mass 0.9. The addition identity gives the same result.\n3. The intersection has probability $0.45+0.55-0.8=0.2$. The disjoint symmetric difference is the union minus the intersection, so its probability is $0.8-0.2=0.6$.\n4. Monotonicity gives $0\\leq P(A\\cap N)\\leq P(N)=0$. By the addition rule, $P(A\\cup N)=P(A)+0-0=P(A)$.\n5. The sum is $(1/3)/(1-2/3)=1$. Reindex the tail starting at 5: $\\sum_{n=5}^{\\infty}(1/3)(2/3)^{n-1}=(2/3)^4=16/81$. Do not use $p_5$ as the tail; it is only the first term.\n6. The intersection of the open-at-zero intervals is empty because every positive $x$ is eventually greater than $1/n$ and zero is never included. The limit of the probabilities $1/n$ is zero. For the closed intervals the intersection is $\\{0\\}$, also of probability zero. The same numerical probability can describe different sets.\n7. Since the union contains each event, the lower bound is the largest individual probability, 0.12. Subadditivity gives the upper bound $0.08+0.12+0.05=0.25$. These bounds do not assume independence. Nesting the smaller events inside the largest achieves the lower bound; disjoint events achieve the upper.\n8. By De Morgan, $(A\\cap B)^c=A^c\\cup B^c$. Each complement has probability zero, and the union bound gives zero for their union. Thus the intersection has probability one. For countably many events use the countable union bound on the complements. An uncountable intersection does not admit this inference in general: each complement of a singleton in a continuous uniform space has probability one, but their intersection over all points is empty.\n\n**Mastery:** derive the complement and monotonicity rules, explain why countable additivity matters, and prove continuity using disjoint increments. Avoid confusing zero-probability events with impossibility or treating a family of all singletons as a countable union when the space is uncountable.\n\nFurther reading: Grimmett and Stirzaker, *Probability and Random Processes*, probability-space foundations; Blitzstein and Hwang, *Introduction to Probability*, introductory probability axioms; Feller, *An Introduction to Probability Theory and Its Applications*, Volume I, discrete probability foundations. These are recommended reading, not claims of page-specific citations.",
  "f63a1cf96024770bf65f7a6770a2cac6bc8dbe3ad27de3b3c323e2d4fd3705d8": "Many probability problems involve events that overlap. An applicant may satisfy several eligibility criteria, a patient may experience multiple symptoms, or a randomly selected sequence may contain more than one pattern.\n\nAdding the individual event probabilities counts outcomes that satisfy several criteria multiple times. Inclusion–exclusion provides an exact correction to this overcounting.\n\nThe principle applies both to set cardinalities and to probability measures, without any requirement that the events be independent or equally likely.\n\nA researcher must distinguish several questions: the probability of at least one event, exactly one event, none of the events, and all of them. These are not interchangeable.\n\nThis lesson develops the algebra and proofs needed to answer such questions systematically. You will derive inclusion–exclusion using membership patterns and indicator functions, obtain useful bounds when higher-order intersections are unknown, and apply these methods to reliability and combinatorial models.\n\nThe prerequisites are set identities, probability axioms and elementary binomial coefficients. The binomial notation $\\binom{r}{k}$ means the number of ways to choose $k$ of $r$ distinct positions; a systematic treatment follows in L04.",
  "4ce9af4e4b4f35a3a4165e556356ec55a20c6e5fe77e4536ba8d979c539eb863": "De Morgan's laws express how negation acts on unions and intersections:\n\n$$\n\\left(\\bigcup_{i=1}^n A_i\\right)^c=\\bigcap_{i=1}^n A_i^c,\n$$\n\n$$\n\\left(\\bigcap_{i=1}^n A_i\\right)^c=\\bigcup_{i=1}^n A_i^c.\n$$\n\nTo prove the first, an outcome lies outside the union precisely when it is in none of the sets, equivalently when it belongs to every complement. For the second, an outcome lies outside the intersection precisely when at least one membership condition fails.\n\nBoth identities also hold for countable families. Combined with the probability complement rule, they provide strategies for problems where the direct event is difficult but its complement is simple.\n\nFor example, the event that a group contains at least one defective component is the complement of the event that every component is non-defective. To calculate the latter probability as a product would require an additional independence assumption, not De Morgan's law alone.\n\nFor two events, let $p=P(A)$, $q=P(B)$ and $r=P(A\\cap B)$. The four disjoint regions have masses\n\n| Region | Probability |\n|---|---:|\n| Both | $r$ |\n| A only | $p-r$ |\n| B only | $q-r$ |\n| Neither | $1-p-q+r$ |\n\nNonnegativity yields the Fréchet bounds\n\n$$\n\\max(0,p+q-1)\\leq r\\leq\\min(p,q).\n$$\n\nThese conditions are necessary and sufficient for a joint two-event model with those marginal probabilities. Sufficiency follows by constructing a four-outcome space whose masses are the four table entries.\n\nThe sum of the entries is one, so any value in the displayed interval defines a valid probability model. This construction is a useful counterexample method: rather than speculating about what is possible, specify the four region masses and check their validity.\n\nExactly one event has probability $p+q-2r$, while at least one has probability $p+q-r$. Note the two different correction coefficients. The intersection contributes twice to the marginal sum and must contribute zero to the exactly-one event, but once to the union.\n\nIf the events are disjoint, both expressions coincide. If the events are identical, the exactly-one probability is zero and the union probability is the common marginal probability.",
  "44e95d7ca42634dc00baee7113f54a6fa692d17e57ab6cd163978ed79330f453": "Apply the two-event rule to $A\\cup B$ and $C$:\n\n$$\nP(A\\cup B\\cup C)=P(A\\cup B)+P(C)-P((A\\cup B)\\cap C).\n$$\n\nUse distributivity to write $(A\\cup B)\\cap C=(A\\cap C)\\cup(B\\cap C)$. Applying the two-event formula again to both unions yields\n\n$$\n\\begin{aligned}\nP(A\\cup B\\cup C)&=P(A)+P(B)+P(C)\\\\\n&\\quad-P(A\\cap B)-P(A\\cap C)-P(B\\cap C)\\\\\n&\\quad+P(A\\cap B\\cap C).\n\\end{aligned}\n$$\n\nThe triple-intersection term is added back because any outcome belonging to all three events is counted three times in the individual sum and subtracted three times in the pair sum. Without the final correction, it would contribute zero instead of one.\n\nAn outcome in exactly two events contributes twice and is subtracted once. An outcome in exactly one event contributes once and is never subtracted.\n\nThe coefficient of every outcome in the union is therefore exactly one.\n\nDefine $N(\\omega)=\\mathbf1_A(\\omega)+\\mathbf1_B(\\omega)+\\mathbf1_C(\\omega)$, the number of events that occur. Let $S_1$ be the sum of individual probabilities, $S_2$ the sum of pairwise intersection probabilities, and $S_3=P(A\\cap B\\cap C)$.\n\nSince a point with $N=2$ contributes once to $S_2$, whereas a point with $N=3$ contributes three times, we have\n\n$$\nP(N=3)=S_3,\\qquad P(N=2)=S_2-3S_3.\n$$\n\nThe individual sum counts an outcome with multiplicity $N$, so $S_1=P(N=1)+2P(N=2)+3P(N=3)$. Substitution gives $P(N=1)=S_1-2S_2+3S_3$. The remaining mass is $P(N=0)=1-S_1+S_2-S_3$.\n\nThese four probabilities must all be nonnegative; checking them provides a necessary consistency test for numerical data on three-event overlaps.",
  "c64531057d09ec054012706d11fbd1406e1dc80c780bf24e51beab3b4a86fe25": "For an event $A$, its indicator $\\mathbf1_A(\\omega)$ is 1 when $\\omega\\in A$ and 0 otherwise. Indicators turn set operations into algebra: the indicator of an intersection is the product of its constituent indicators, and the indicator of a complement is $1-\\mathbf1_A$. The indicator of the union of $n$ events is therefore\n\n$$\n\\mathbf1_{\\cup_i A_i}=1-\\prod_{i=1}^n(1-\\mathbf1_{A_i}).\n$$\n\nThis is a pointwise identity, not a formula that multiplies probabilities. Expanding the finite product by the distributive law gives the sum of individual indicators, minus the sum of products over pairs, plus the sum over triples, and so on.\n\nTaking expectations (or integrating with respect to the measure) uses the facts that $E[\\mathbf1_A]=P(A)$ and expectation is linear for finite sums. Thus\n\n$$\nP\\left(\\bigcup_{i=1}^n A_i\\right)=\\sum_{k=1}^n(-1)^{k+1}\\sum_{1\\leq i_1<\\cdots<i_k\\leq n}P(A_{i_1}\\cap\\cdots\\cap A_{i_k}).\n$$\n\nHere the inner sum enumerates every distinct subset of indices of size $k$ exactly once. No product of individual probabilities has been substituted for an intersection; such a substitution would require an appropriate joint independence assumption.\n\nThe formula also holds with $P$ replaced by cardinality for finite sets, because summing pointwise indicators over a finite space counts members.\n\nAn alternative proof examines an outcome contained in exactly $r$ events. For $r\\geq1$, it contributes $\\binom{r}{k}$ terms to the sum over $k$-fold intersections. Its total coefficient is\n\n$$\n\\sum_{k=1}^r(-1)^{k+1}\\binom{r}{k}=1,\n$$\n\nbecause the binomial expansion of $(1-1)^r$ is zero. For $r=0$, the coefficient is zero. This proof reveals exactly why the alternating correction works.\n\nThe total number of nonempty subsets of $n$ indices is $2^n-1$. Exact inclusion–exclusion can therefore become computationally expensive even when all intersection probabilities are available.",
  "a3ee4f1613bfc5afebf2889d06059b6179e0954470ac5dad8742daf6dbff2cf3": "Let $S_k$ denote the sum of the probabilities of all $k$-fold intersections. Define the partial sum $T_m=S_1-S_2+\\cdots+(-1)^{m+1}S_m$. For $m\\leq n$, odd truncation orders give upper bounds and even truncation orders give lower bounds:\n\n$$\nT_{2j}\\leq P(\\cup_i A_i)\\leq T_{2j-1}\n$$\n\nwhenever the respective truncation orders are defined. In particular, $S_1-S_2\\leq P(\\cup_i A_i)\\leq S_1$. As probabilities lie in $[0,1]$, intersect these bounds with that interval.\n\nThese are the **Bonferroni inequalities**. They are not an approximation justified by assuming small intersections; they are deterministic consequences of the event algebra.\n\nFor a proof, at an outcome belonging to exactly $r\\geq1$ events, the truncated coefficient is $\\sum_{k=1}^{\\min(m,r)}(-1)^{k+1}\\binom rk$. If $m\\geq r$ it equals one. If $m<r$, Pascal's identity $\\binom rk=\\binom{r-1}k+\\binom{r-1}{k-1}$ gives the telescoping identity\n\n$$\n\\sum_{k=0}^m(-1)^k\\binom rk=(-1)^m\\binom{r-1}{m}.\n$$\n\nSubtracting this expression from one gives the truncated coefficient $1-(-1)^m\\binom{r-1}{m}$. For odd $m$ it is at least one and for even $m$ at most one.\n\nIf $r=0$ both the truncated coefficient and the union indicator are zero. Integrating the pointwise inequalities proves the result. This is stronger reasoning than simply asserting that an alternating series oscillates: the intersection sums need not decrease monotonically.\n\nA useful application is multiple hypothesis testing. If a family of $m$ null hypotheses is tested and each true null has false-rejection probability at most $\\alpha/m$, the union bound ensures that the probability of at least one false rejection is at most $\\alpha$, regardless of dependence, provided the tests have their stated marginal error control.\n\nThis is the mathematical basis of the Bonferroni correction. The example introduces a connection to inference; the theory of testing and the interpretation of significance levels belong to the later Statistical Inference course.",
  "793092e49d5c3c5758066a804eb1f1033499ed5ee2070ee30da39af56d328969": "**Example 1 — Two services.** In a survey, $P(A)=0.65$ for use of service A, $P(B)=0.5$ for B and $P(A\\cap B)=0.3$. Then the union probability is 0.85, exactly one is 0.55 and neither is 0.15.\n\nThe four disjoint cell masses are 0.3,0.35,0.2,0.15; they are nonnegative and sum to one. If the intersection had been reported as 0.1, the union would be 1.05, proving that the input summaries were inconsistent.\n\n**Example 2 — Three overlapping events.** Let individual masses be 0.40,0.35,0.30; pair masses be 0.15,0.12,0.10; and the triple mass be 0.05. Then $S_1=1.05$, $S_2=0.37$, $S_3=0.05$.\n\nAt least one occurs with probability $1.05-0.37+0.05=0.73$. Exactly two occurs with probability $0.37-3(0.05)=0.22$, exactly one with probability $1.05-2(0.37)+3(0.05)=0.46$, and none with probability 0.27.\n\nChecking the sum gives $0.05+0.22+0.46+0.27=1$. Individual only-A mass, for instance, equals $0.40-0.15-0.12+0.05=0.18$. The triple mass must be added back because it is subtracted twice when removing both pairwise intersections from A.\n\n**Example 3 — Divisibility.** Select an integer uniformly from 1 through 120. Define events that the integer is divisible by 2,3,5. Their sizes are 60,40,24.\n\nPairwise intersections count multiples of the least common multiples 6,10,15: sizes 20,12,8. The triple counts multiples of 30: size 4. The union has $60+40+24-20-12-8+4=88$ members, giving probability $88/120=11/15$.\n\nThe number divisible by none is 32. Note that the method counts distinct integers even if they satisfy multiple divisibility rules.\n\n**Example 4 — Bounding system failure.** Let four failure events each have probability 0.10, with all six pairwise intersection probabilities equal to 0.02. Then $S_1=0.4$ and $S_2=0.12$.\n\nThe probability of at least one failure lies in $[0.28,0.40]$. If all triple probabilities are known to be 0.005, then $S_3=0.020$ and the upper bound improves to 0.30.\n\nThe exact result still depends on the fourfold intersection. In engineering practice the interval may suffice for a decision even if the full dependence structure cannot be estimated reliably.\n\n**Example 5 — Random permutation with matching positions.** Assign four distinct letters uniformly at random to four labelled envelopes, one per envelope. Let $A_i$ be the event letter $i$ is in its matching envelope.\n\nFixing one match leaves $3!$ arrangements; fixing two leaves $2!$; fixing three leaves $1!$; fixing four leaves $0!=1$. There are respectively 4,6,4,1 choices of fixed positions.\n\nThe number of permutations with at least one match is $4(6)-6(2)+4(1)-1=15$. Of the $4!=24$ equally likely permutations, 9 have no match, so the probability of no match is $9/24=3/8$. This is a first example of derangements, generalised in L04.",
  "efa5ef98573ab033808c5afff67c8293cae1c6d9121d02de7363895bb3f41be2": "The next program evaluates inclusion–exclusion for divisibility events. Instead of coding a separate formula for two, three or four events, it iterates through the subsets of event indices.\n\nInteger arithmetic avoids rounding and the direct union independently verifies the result.\n\n```python\nfrom itertools import combinations\nfrom fractions import Fraction\nomega = set(range(1, 121))\nevents = [{x for x in omega if x % d == 0} for d in (2,3,5)]\nterms = [sum(len(set.intersection(*group))\n             for group in combinations(events, k))\n         for k in range(1, len(events)+1)]\nanswer = sum((-1)**k * t for k,t in enumerate(terms))\nassert terms == [124,40,4]\nassert answer == len(set.union(*events)) == 88\nprint(terms, answer, Fraction(answer,len(omega)))\n```\n\nExpected output is `[124, 40, 4] 88 11/15`. For an extension add the event of divisibility by 7, recompute the exact result and compare the first two Bonferroni bounds.\n\nExplain why enumerating the union is cheap for 120 integers but may be infeasible for huge implicit spaces. In some problems intersection probabilities have analytical expressions even when listing individual outcomes is impractical; inclusion–exclusion is most valuable in that setting.",
  "67e3e65c91594b18abc6518aed78e9feffdfa12ba7067b5a5e4bc64faecdcc12": "Combinatorics studies finite arrangements and selections. In probability, it provides a way to calculate the masses of events when a finite elementary sample space is uniform.\n\nA counting problem should be solved by asking what constitutes one outcome, whether order matters, whether repetition is permitted, whether objects are distinguishable, and which constraints are imposed. Choosing a formula before answering these questions is a frequent source of error.\n\nSuppose a committee of three students is selected from ten. Selecting Alice, Ben and Chen in that order produces the same committee as selecting Chen, Alice and Ben.\n\nIn contrast, awarding first, second and third prizes to the same three students in different orders produces different outcomes. If the underlying procedure selects students sequentially without replacement with uniform choice among those remaining, ordered triples are equally likely; because every unordered committee corresponds to the same six ordered triples, committees are also equally likely.\n\nThis equality of multiplicities is what justifies counting in the reduced space. It would fail under a procedure that gives different students different selection probabilities.\n\nAfter studying this chapter, you should be able to derive the product rule, permutations, combinations and multinomial coefficients; distinguish sampling with and without replacement; solve constrained counting problems using bijections, complement counting and inclusion–exclusion; and verify results with exact enumeration. The lesson assumes the event algebra and probability axioms from L01–L03.\n\nWe introduce a few advanced techniques, including occupancy and generating functions, as extensions that prepare you for discrete probability models later in the course.",
  "027e69968a1266c05409b76d2589ad83c1970a1d4fbbe44293341ce2f3252282": "The **addition principle** states that if a task can be completed through mutually exclusive alternatives with $m_1,\\ldots,m_k$ possibilities, then the total count is $m_1+\\cdots+m_k$. It is a statement about disjoint sets.\n\nIf alternatives overlap, they must first be partitioned into disjoint cases or corrected using inclusion–exclusion.\n\nThe **multiplication principle** states that if the first stage has $m_1$ possible choices and for each first-stage choice the second stage has exactly $m_2$ possibilities, then the number of ordered choice pairs is $m_1m_2$. The same reasoning applies to $k$ stages when each stage has a fixed number of choices for every permitted history.\n\nTo prove the two-stage result, partition the pairs according to the first choice. Each of the $m_1$ disjoint groups has $m_2$ members, so the addition principle gives $m_1m_2$.\n\nIf the second-stage count depends on the first-stage choice, the correct total is the sum of those varying counts, not a product of arbitrary averages.\n\nFor example, a code containing one of 26 letters followed by two digits has $26\\cdot10\\cdot10=2600$ possibilities when digits may repeat and leading zero is permitted in the digit part. If the digits must be distinct, the count becomes $26\\cdot10\\cdot9=2340$.\n\nIf a rule says that codes beginning with A may use only even digits, while all other letters may use any digits, then the count with repetition is $5^2+25\\cdot10^2=2525$. Partitioning on the initial letter resolves the differing numbers of continuations.\n\nCounting and probabilistic independence are different ideas. The multiplication principle counts feasible paths through a decision tree. Independence is a property of the measure assigned to events.\n\nThe fact that a Cartesian product contains $mn$ pairs says nothing by itself about how the probability mass is distributed across those pairs.",
  "26cdd2d645513dcce480417e61c31156466d8341e299d33b59aedd293edbc64a": "The factorial of a nonnegative integer is defined by $n!=n(n-1)\\cdots1$ for $n\\geq1$, with $0!=1$. The convention at zero counts the single empty arrangement and makes recursive counting identities consistent.\n\nA permutation of $n$ distinct objects places all objects into $n$ labelled positions. There are $n$ choices for the first position, $n-1$ for the second, and so on.\n\nThe multiplication principle yields $n!$. If only $r$ ordered positions are filled using distinct objects, the count is the falling factorial\n\n$$\nP(n,r)=n(n-1)\\cdots(n-r+1)=\\frac{n!}{(n-r)!},\\qquad 0\\leq r\\leq n.\n$$\n\nWhen repetition is permitted and each of the $r$ positions independently has $n$ available symbols, the count is $n^r$. Here the word independently refers to the unrestricted choices in counting, not necessarily to a stochastic independence assumption.\n\nIf a multiset contains $n_1$ indistinguishable objects of type 1, $n_2$ of type 2, and so on, with $\\sum_j n_j=n$, the number of distinct arrangements is\n\n$$\n\\frac{n!}{n_1!n_2!\\cdots n_k!}.\n$$\n\nTo derive this, temporarily label objects within each type so that all $n$ objects are distinct. There are $n!$ labelled arrangements. Each unlabelled arrangement corresponds to exactly $\\prod_j n_j!$ labelled arrangements obtained by permuting the labels within each type.\n\nDivide by this constant multiplicity. It is essential that the multiplicity is constant; division by a convenient factorial is not valid in general for constrained arrangements with variable symmetry.\n\nThe same coefficient appears when assigning $n$ labelled observations to $k$ labelled categories with specified category counts. Choose $n_1$ observations for the first category, then $n_2$ of the remaining observations for the second, and continue.\n\nMultiplying the successive combination counts and cancelling factorials produces the multinomial coefficient. Later this will become the combinatorial factor in the multinomial probability distribution, which also includes the category probabilities.",
  "6d058117a6890cb5ebb0840d421ca956d4f48f3f8e17e4e2e27ceae564ade62a": "If order is irrelevant and repetition is forbidden, the number of $r$-element subsets of an $n$-element set is\n\n$$\n\\binom nr=\\frac{n!}{r!(n-r)!}.\n$$\n\nProof: every unordered subset of size $r$ corresponds to exactly $r!$ ordered arrangements, so $P(n,r)=r!\\binom nr$. Rearranging gives the formula.\n\nThis establishes the difference between ordered selection and unordered selection rather than treating two formulas as unrelated facts.\n\nThe identity $\\binom nr=\\binom n{n-r}$ follows from the bijection between a selected subset and its complement. Pascal's identity\n\n$$\n\\binom nr=\\binom{n-1}{r}+\\binom{n-1}{r-1}\n$$\n\nfollows by fixing one distinguished object and partitioning all $r$-element subsets according to whether that object is absent or present. Adopt the convention that $\\binom nr=0$ when $r<0$ or $r>n$ for nonnegative integer $n$. This makes boundary cases consistent.\n\nThe binomial theorem is\n\n$$\n(x+y)^n=\\sum_{r=0}^n\\binom nr x^{n-r}y^r.\n$$\n\nEach term in the expanded product corresponds to choosing either $x$ or $y$ in each factor. To obtain $x^{n-r}y^r$, exactly $r$ factors contribute $y$, giving the coefficient $\\binom nr$.\n\nSetting both variables to one gives $\\sum_r\\binom nr=2^n$, another proof of the power-set cardinality derived in L01. Setting $x=1,y=-1$ gives the alternating-sum identity used for inclusion–exclusion.\n\nThese are examples of a recurring theme: an algebraic coefficient can be interpreted as the count of a finite combinatorial object.\n\nFor two disjoint populations of sizes $a$ and $b$, selecting $r$ elements from their union gives Vandermonde's identity:\n\n$$\n\\binom{a+b}{r}=\\sum_{j=0}^{r}\\binom aj\\binom b{r-j}.\n$$\n\nThe left side counts all size-$r$ selections directly. The right side partitions them according to the number $j$ chosen from the first population.\n\nThis identity is central to checking the normalisation of the hypergeometric distribution. In algebraic terms, it also follows by equating the coefficient of $x^r$ in $(1+x)^{a+b}$ and $(1+x)^a(1+x)^b$.",
  "757c71a34197510afba6cc09319bcb1b8505aef66933e28178af38d5932d3a0b": "### Stars and bars\n\nThe number of solutions in nonnegative integers to $x_1+\\cdots+x_k=n$, for $k\\geq1$, is\n\n$$\n\\binom{n+k-1}{k-1}.\n$$\n\nConstruct a string of $n$ stars and $k-1$ bars. The number of stars before the first bar defines $x_1$, between the first and second bar defines $x_2$, and so on.\n\nAdjacent bars represent empty categories. Every solution corresponds to exactly one string and vice versa. Choosing the $k-1$ bar positions proves the count.\n\nIf all $x_i\\geq1$, write $y_i=x_i-1$, so $\\sum_i y_i=n-k$. The count is $\\binom{n-1}{k-1}$ when $n\\geq k$ and zero otherwise. More general lower bounds $x_i\\geq a_i$ are handled by subtracting $a_i$ from each variable.\n\nUpper bounds need additional restrictions: for instance, with $x_i\\leq b$, count unrestricted solutions and subtract events where a coordinate is at least $b+1$, using inclusion–exclusion to correct overlaps.\n\nStars and bars counts **occupancy vectors**, not assignments of distinguishable objects. Assigning $n$ distinct balls to $k$ labelled boxes with no restrictions gives $k^n$ assignments.\n\nThe vector $(n,0,\\ldots,0)$ corresponds to one assignment, whereas a more balanced vector generally corresponds to many. For example, two distinguishable balls independently allocated to two boxes with equal probability produce four assignments.\n\nThe occupancy vectors $(2,0),(1,1),(0,2)$ have probabilities $1/4,1/2,1/4$, not equal probabilities. This repeats the reduced-space lesson from L01 in a more general setting.\n\n### Derangements and restricted permutations\n\nA derangement of $n$ distinct objects is a permutation with no fixed point. From L03, fixing a set of $k$ positions leaves $(n-k)!$ possibilities; there are $\\binom nk$ choices of fixed positions. Applying inclusion–exclusion to the complement yields\n\n$$\nD_n=\\sum_{k=0}^n(-1)^k\\binom nk(n-k)!=n!\\sum_{k=0}^n\\frac{(-1)^k}{k!}.\n$$\n\nThus the probability of no fixed point in a uniform permutation is the finite alternating sum, tending to $e^{-1}$ by the exponential series. This is a limiting statement, not the exact answer for small $n$.\n\nFor $n=3$, $D_3=2$ and the probability is $1/3$; for $n=4$, it is $3/8$. The error of the alternating approximation to $e^{-1}$ is bounded by the next term $1/(n+1)!$.\n\nFor distinct objects in a circular arrangement where rotations, but not reflections, are regarded as identical, the number of arrangements is $(n-1)!$ for $n\\geq1$. Fix one distinguished object at a reference position, thereby choosing one representative of each rotation class.\n\nIf reflections are also identified, further symmetry reasoning is required; for distinct objects and $n\\geq3$, the classes pair under reflection and the count is $(n-1)!/2$. Do not apply these formulas when seats are labelled or repeated objects create nontrivial symmetries.\n\n### Generating-function viewpoint\n\nThe polynomial $(1+x+\\cdots+x^b)^k$ represents selecting $k$ nonnegative counts each at most $b$. The coefficient of $x^n$ counts solutions with sum $n$, because a product term chooses one exponent from each factor and their exponents add.\n\nThis is an algebraic method for constrained occupancy. The coefficients can be computed by polynomial multiplication or dynamic programming.\n\nThe generating functions introduced here are counting devices; probability generating functions in M04 attach probabilities to coefficients instead of raw counts.",
  "9efa4f8538e3eb040e2d0bc6066203431a4e1aca5fbbc1447740719e023a33b2": "**Example 1 — Committees with a constraint.** From six mathematics students and four statistics students, select a committee of four uniformly from all four-person subsets. The total count is $\\binom{10}{4}=210$.\n\nAt least two statistics students means exactly two, three or four. The favourable count is $\\binom42\\binom62+\\binom43\\binom61+\\binom44\\binom60=90+24+1=115$.\n\nThe probability is $115/210=23/42$. The cases are disjoint, so addition is legitimate. If the selection were weighted by academic performance rather than uniform, these counts alone would not determine probability.\n\n**Example 2 — Repeated letters.** Count distinct arrangements of BANANA. There are six letters, with A repeated three times, N twice, and B once.\n\nThe count is $6!/(3!2!1!)=60$. To count arrangements starting with B, fix B and arrange the remaining letters in $5!/(3!2!)=10$ ways. Uniform selection from distinct arrangements gives probability $1/6$.\n\nAlternatively, randomly permuting six temporarily labelled letters and then discarding labels induces the same uniform distribution on the distinct strings, because each has exactly $3!2!$ labelled preimages.\n\n**Example 3 — Sampling without replacement.** An urn contains eight red and five blue balls, all physically distinct. Draw four balls uniformly without replacement.\n\nEvery unordered four-ball subset is equally likely under sequential uniform drawing. The number with exactly two red and two blue is $\\binom82\\binom52=28\\cdot10=280$.\n\nTotal subsets $\\binom{13}{4}=715$. Probability $280/715=56/143$. If draws were with replacement, this would instead be a binomial probability $\\binom42(8/13)^2(5/13)^2$ under independent uniform draws.\n\nThe distinction arises because without replacement the pool composition changes after each draw.\n\n**Example 4 — Bounded occupancy.** Find nonnegative solutions of $x_1+x_2+x_3=8$ with each $x_i\\leq4$. Unrestricted solutions: $\\binom{10}{2}=45$.\n\nA violating coordinate is at least 5. Subtract 5 from that coordinate; the remaining sum is 3, giving $\\binom52=10$ solutions for each of three violations.\n\nTwo coordinates cannot simultaneously be at least 5 because their sum would exceed 8. Thus the valid count is $45-3(10)=15$. This problem illustrates that a subtraction argument requires checking intersections of violation events, not just their individual sizes.\n\n**Example 5 — Birthday model.** Under the idealised model of 365 equally likely birthdays and independent individuals, the probability that all $r$ birthdays are distinct for $r\\leq365$ is\n\n$$\n\\frac{365\\cdot364\\cdots(365-r+1)}{365^r}=\\prod_{j=0}^{r-1}\\left(1-\\frac{j}{365}\\right).\n$$\n\nFor $r=23$, the complement is approximately 0.5073, so a shared birthday is more likely than not. For $r>365$, the distinct-birthday event is impossible by the pigeonhole principle.\n\nThe assumptions omit leap days and real seasonal variation; the result is a mathematical model, not a precise empirical probability for every population. The probability is large because there are $\\binom{23}{2}=253$ pairs that could match, but those pair events overlap, so simply multiplying 253 by $1/365$ is not exact.\n\n**Example 6 — Onto assignments.** Assign four labelled tasks independently and uniformly to three labelled workers. The total count is $3^4=81$.\n\nTo require that every worker receives at least one task, exclude assignments omitting at least one worker. For any one omitted worker there are $2^4$ assignments; for any two omitted workers there is $1^4$ assignment; omitting all three is impossible.\n\nThe count is $81-3(16)+3(1)=36$. The probability is $36/81=4/9$. An alternative derivation observes that the only positive occupancy pattern is $(2,1,1)$ up to permutation.\n\nChoose the worker with two tasks in three ways and its tasks in $\\binom42=6$ ways; distribute the remaining two to the remaining workers in $2!=2$ ways, giving 36. Agreement between independent derivations is a powerful correctness check.",
  "9f251bc5e8d1117cd485940a0a1638741b673a1e5d2e9558aa59b3e9ea380ff0": "The following Python program checks the bounded occupancy result by enumeration, the urn calculation using exact integer arithmetic, and the birthday probability by a stable product rather than evaluating large factorials. The standard library is sufficient.\n\n```python\nfrom itertools import product\nfrom math import comb, prod\nfrom fractions import Fraction\nvalid = [x for x in product(range(5), repeat=3) if sum(x)==8]\nassert len(valid)==comb(10,2)-3*comb(5,2)==15\nurn = Fraction(comb(8,2)*comb(5,2),comb(13,4))\nassert urn == Fraction(56,143)\nbirthday = 1-prod(1-j/365 for j in range(23))\nassert 0.5072 < birthday < 0.5074\nprint(len(valid),urn,f'{birthday:.4f}')\n```\n\nExpected output is `15 56/143 0.5073`. For substantially larger birthday spaces, log-probabilities can avoid underflow: compute $\\sum_j\\log(1-j/N)$ and exponentiate to obtain the distinct probability.\n\nA numerically careful implementation uses `log1p(-j/N)` and `-expm1(log_probability)` to calculate a small complement accurately. For $r>N$, return one for the collision probability directly rather than taking the logarithm of zero.\n\nFor large discrete counting spaces, exact integer formulas often outperform enumeration by many orders of magnitude; enumeration remains a useful test on small cases.",
  "29b28e75d54915a0aedf26b90067310a4618890ce9724a6d7a0d8ef3a68305e0": "1. With repetition $10^4=10000$. Without repetition $10\\cdot9\\cdot8\\cdot7=5040$. These are ordered strings. Removing leading-zero codes would change the first factor, but that restriction is explicitly absent.\n2. There are ten letters. Temporarily labelling each occurrence gives $10!$ arrangements; every unlabelled string has $3!3!2!$ labelled versions. The count is $10!/(3!3!2!)=50,400$.\n3. Favourable committees number $\\binom73\\binom62=35\\cdot15=525$. Total $\\binom{13}5=1287$. The probability is $525/1287=175/429$. Order is irrelevant, and every size-five subset is equally likely by assumption.\n4. Partition all size-three selections according to how many members come from the first group. The identity follows generally because these cases are disjoint and exhaustive. Numerically, $\\binom73=35$, while the right-hand terms are $1\\cdot1+4\\cdot3+6\\cdot3+4\\cdot1=35$.\n5. Stars and bars gives $\\binom{13}3=286$. For positive counts subtract one from each coordinate, leaving six stars; the count is $\\binom93=84$. The variables describe counts, not the assignment of labelled objects.\n6. Unrestricted solutions number $\\binom92=36$. For a coordinate at least 4, subtract four to leave sum 3, giving $\\binom52=10$ solutions per coordinate. Two such violations cannot coexist since their sum would be at least 8. Hence $36-30=6$. These are permutations of $(3,3,1)$ and $(3,2,2)$, three each, confirming the count.\n7. $D_6=6!\\left(1-1+1/2!-1/3!+1/4!-1/5!+1/6!\\right)=265$. Probability $265/720=53/144$. This is close to but not exactly $1/e$.\n8. Total assignments $3^5=243$. Inclusion–exclusion gives $3^5-3(2^5)+3(1^5)=150$, hence probability $150/243=50/81$. Occupancy vectors have unequal multinomial multiplicities: $(5,0,0)$ has one assignment while $(2,2,1)$ has $5!/(2!2!1!)=30$. Uniform probability on assignments therefore does not imply uniform probability on occupancy vectors.\n\n**Module synthesis:** Before using any counting formula, identify the elementary outcomes and justify equiprobability. Use bijections to establish equivalence between counting representations, disjoint cases to justify addition and constant multiplicity to justify division.\n\nInclusion–exclusion handles overlapping constraints and generating functions give a systematic method for bounded sums. The next module develops conditional probability and independence, which are properties of measures rather than mere counting rules.\n\nRecommended reading: Ross, *A First Course in Probability*, combinatorial analysis; Blitzstein and Hwang, *Introduction to Probability*, counting and sampling; Feller, *An Introduction to Probability Theory and Its Applications*, Volume I, combinatorial problems. Edition-specific chapter and page references should be checked before formal publication.",
  "55a9f4560cf7aa3cda362783b92f7dad6c9a4c6c83492d5f2b4767e438d59e45": "A probability is always relative to a model. If a random observation tells us that event $B$ has occurred, we should restrict our attention to the outcomes compatible with $B$, retaining their relative weights.\n\nThis is different from changing the physical experiment or making a causal intervention. For example, learning that a randomly selected patient has a symptom changes the distribution of possible diagnoses, but does not establish that the symptom caused the disease.\n\nThis chapter develops conditioning as a new probability measure and uses it to distinguish sampling with and without replacement. Prerequisites: events, intersections, additivity and probability measures.",
  "c428f15c4b61326df33fa72a6e4c0f4b5bdcc3a606cc9bcd2bd69e09960cd546": "**Example 1: dice.** Given that the sum of two fair independent dice is 8, the five compatible ordered outcomes are $(2,6),(3,5),(4,4),(5,3),(6,2)$. Only three have first die at least 4, hence the conditional probability is $3/5$.\n\nUnconditional probability is $1/2$; the observed sum changes the weights.\n\n**Example 2: sequential sampling.** An urn contains 4 red and 6 blue balls. Given first red, second red has probability $3/9$, whereas given first blue it is $4/9$.\n\nWith replacement, the second-draw probability would be $4/10$ under either observation. Without replacement, $P(R_1\\cap R_2)=(4/10)(3/9)=2/15$.\n\n**Example 3: unequal probabilities.** A manufacturing process produces items from lines A and B in proportions 0.7 and 0.3; their defect rates are 0.02 and 0.05. The joint probability of line A and defect is 0.014, and overall defect probability is $0.014+0.015=0.029$.\n\nGiven defect, line A has probability $14/29$, not 0.7. The defective sample overrepresents the higher-risk line.",
  "78847a74415a5b043789291fedfcc314acf1a31ad7bee2080e0de145b32409a1": "Consider two independent fair coin tosses. Conditioning on at least one head leaves HH, HT, TH equally likely. Each toss has head probability $2/3$ under this conditional measure, but both heads has probability $1/3\\ne4/9$.\n\nAn observation about both variables creates dependence in the selected population. This is a basic model of selection bias: an association within a subgroup may differ from association in the original population.\n\nIt is not generally appropriate to interpret a conditional association causally. In data analysis specify how records entered the sample and whether the condition refers to a measurement, selection criterion or intervention.",
  "43f987926c733eb0c22dbeccf8a0f6f78758442f49946dd2999f0b9085e7b72b": "Many experiments occur in stages: select a population, select an individual, observe a measurement. The chain rule represents joint events as a product of conditional probabilities, while the law of total probability recombines mutually exclusive routes.\n\nStudents should distinguish summing across disjoint alternatives from multiplying along one route, construct probability trees and recognise when independence is an extra assumption.",
  "8674aeb5c5981b4868c211de9f8181c27da7c2e686e3e8d5de5a653d8d344db3": "Because $\\Omega=\\dot\\bigcup_i B_i$, we have $A=A\\cap\\Omega=\\dot\\bigcup_i(A\\cap B_i)$. Countable additivity therefore yields $P(A)=\\sum_i P(A\\cap B_i)$, and the conditional definition converts each summand.\n\nThe chain rule follows by induction: multiply the formula for the first $n-1$ events by $P(A_n\\mid \\cap_{i<n}A_i)$. A useful extension under an additional event $C$ with positive probability is $P(A\\mid C)=\\sum_iP(A\\mid B_i\\cap C)P(B_i\\mid C)$, omitting zero-mass cells.\n\nApply the partition proof to the conditional measure established in L05.",
  "13b6c3d991520572178a0e538a5cf33a3c51e853c625c03a494656c5a17e32ce": "**Example 1: three-stage quality control.** The two factories F1 and F2 supply 60% and 40%. Defect rates are 1% and 4%; a defective item fails a screening test with probability 0.9, regardless of factory.\n\nThe joint probability of F2, defect and failure is $0.4(0.04)(0.9)=0.0144$. Total defect-and-failure probability is $0.6(0.01)(0.9)+0.0144=0.0198$. We have not assumed the test's behaviour for nondefective items.\n\n**Example 2: sequential draws.** Three green and two yellow balls are drawn twice without replacement. The paths GG, GY, YG, YY have probabilities $3/10,3/10,3/10,1/10$. Exactly one green has probability $0.6$; at least one green $0.9$.\n\n**Example 3: repeated attempts.** A device succeeds independently on each attempt with probability $p$. Probability first success at attempt $k$ equals $(1-p)^{k-1}p$.\n\nThe probability of success by attempt $n$ is the sum of a geometric series $1-(1-p)^n$. For $p=0.2,n=5$ this is 0.67232. Independence and constant success probability are essential; with stage-specific $p_i$ the survival product instead uses conditional failure probabilities.",
  "1d7648a5e0b34211b5392b07f3c35045fa8fc70afdcc85e518c906156cfcba35": "Suppose risks in age strata are 0.02 and 0.10, with younger/older weights 0.8 and 0.2 in population A. Overall risk is 0.036. With weights 0.3 and 0.7 in population B it is 0.076, even though stratum-specific risks are identical.\n\nAggregation changes the weights. Comparing standardised risks uses a common reference distribution instead of each group's own weights. This is an early connection between probability and epidemiologic adjustment. The calculation is descriptive and depends on the strata chosen.",
  "29c118a3e2548a2e1cf72a74013ed88828df3f4f8b0967201fbf8011fd9f1277": "A screening test may detect 95% of people who have a disease, yet most positive tests can be false positives in a low-prevalence population. Bayes' theorem explains this by separating the probability of evidence given a hypothesis from the probability of that hypothesis given evidence.\n\nBy the end, construct priors, likelihoods and posteriors, calculate predictive values and express updates in odds form.",
  "f8ba701f7417aaeb4c2501975b43ca7b01633c43cd7d9239418ae1b8ef39e4df": "**Example 1: natural frequencies.** Prevalence 1%, sensitivity 95%, specificity 90%. In an idealised group of 10,000 people, 100 have disease; expected true positives 95, false positives 990.\n\nPPV $=95/1085=0.0876$. The count representation explains why high sensitivity need not yield high PPV. NPV $=8910/(8910+5)=0.99944$.\n\n**Example 2: prevalence shift.** With prevalence 20% and the same test properties, PPV is $0.19/(0.19+0.08)=0.7037$. Inference about an individual cannot transfer a PPV from one population without checking assumptions.\n\n**Example 3: three suppliers.** Priors $0.5,0.3,0.2$; defect rates $0.01,0.02,0.05$. The marginal defect probability is 0.021; posteriors are $5/21,6/21,10/21$. Though the third supplier supplies only 20%, it becomes the most probable source of a defective item.",
  "581fada69eb17f73493cce3da752d01e00206a9dc4181ffa9761d03bd2b4e493": "For prevalence $\\pi$, sensitivity $s$, and false-positive rate $f>0$, the PPV is $s\\pi/[f+(s-f)\\pi]$. Differentiation gives $sf/[f+(s-f)\\pi]^2>0$ if $s>0$.\n\nThus PPV increases monotonically with prevalence in the constant-performance model. At very low prevalence, improving specificity can be especially valuable because false positives arise from the much larger nondiseased group.\n\nThis is an educational probability model, not a diagnostic recommendation. Real analyses must consider uncertainty in test characteristics, dependence between tests and selection bias.",
  "10c503938a813406be6c972b1197f0ab653e3dcb0c7ea14c6300dcbde0cbb1f3": "Independence says that observing one event does not change the probability of another; it is not the same as disjointness, lack of correlation or absence of causation. It is an assumption or theorem about a specified joint law.\n\nThis lesson formalises pairwise and mutual independence and tests the distinction with counterexamples.",
  "d0e47fc239b398b204c00d224e209f40aea541715684769c4c3ae8754d4e994e": "If $A,B$ are independent, $P(A\\cap B^c)=P(A)-P(A\\cap B)=P(A)(1-P(B))$, so $A$ and $B^c$ are independent. Repeating the argument proves independence for either or both complements.\n\nFor mutually independent events, replacing one event $A_j$ by its complement preserves the product formula for all intersections involving it: subtract the intersection containing $A_j$ from the intersection omitting it. Induction allows any choices of complements.\n\nTherefore exact patterns of successes/failures factorise, supporting binomial calculations. For disjoint positive-probability events, independence is impossible: their joint probability is zero whereas the product is positive.",
  "ed638af8b1915cc0c4f974a5eb61007e059c9acf3a2e4c6d44e8e41eee42f0d7": "**Example 1: parity.** Toss two independent fair coins. Let $A$ be first head, $B$ second head, and $C$ equal results. All have probability $1/2$ and every pair intersects with probability $1/4$.\n\nBut $A\\cap B\\cap C$ occurs only at HH, probability $1/4\\ne1/8$. Pairwise independence holds, mutual independence fails.\n\n**Example 2: latent groups.** Select group G uniformly from two groups. Within group 1, two binary measurements are independent with success probability 0.1; within group 2 both have probability 0.9.\n\nMarginal success probability of each is 0.5, and joint success is $(0.01+0.81)/2=0.41>0.25$. Conditional independence does not eliminate dependence from shared group membership.\n\n**Example 3: reliability.** Independent components have reliability 0.9,0.8,0.95. A series system works only when all work, probability 0.684.\n\nA parallel system works when at least one works, probability $1-(0.1)(0.2)(0.05)=0.999$. A common power supply can invalidate these products.",
  "1bfe74e765d386baf20c3cb6dde1e1a9739c57f5f6751f9fce20dca0703276b8": "In a factorial experiment, random assignment may justify independence between assignment variables by design, not independence between the eventual outcomes. Shared environments, common measurement error and population mixtures introduce dependence.\n\nConversely, an exact zero sample correlation does not demonstrate independence of random variables. Independence tests assess evidence against a model; failure to reject is not proof of independence.\n\nA careful analysis records which variables or stages are assumed independent and why.",
  "a093dfd27654764cb6fc90442ca27bc1fb734221f45ad9ceeb7111910924e4a0": "The posterior after one observation becomes the prior for the next observation. However, the likelihood of the next observation must be conditional on everything already observed.\n\nThis lesson integrates the chain rule and Bayes' theorem, explains dependence in repeated tests, and introduces a simple conjugate model as preparation for Bayesian statistics.",
  "731757a9cf1b86b42ef29f545cac9e2c22376c4e08f5095ea96a9e117e77424b": "For independent Bernoulli observations conditional on a shared unknown parameter $p$, a sequence with $s$ successes and $f$ failures has likelihood $p^s(1-p)^f$. A prior density proportional to $p^{a-1}(1-p)^{b-1}$ for $a,b>0$ gives posterior proportional to $p^{a+s-1}(1-p)^{b+f-1}$.\n\nNormalisation is a beta integral (L27). The posterior is Beta$(a+s,b+f)$, and its predictive probability of the next success is $(a+s)/(a+b+s+f)$.\n\nThis is not the same as assuming observations are marginally independent: integrating out the common $p$ creates dependence.",
  "bad1b621d564f7f43efd71450fbc7e92f9e32ba2178da4a8359cc8ccba47ccf7": "**Example 1:** A coin is either fair or has head probability 0.8, initially equally likely. One head gives posterior biased probability $0.8/(0.8+0.5)=8/13$. After three heads, posterior odds are $(0.8/0.5)^3=4.096$, giving $512/637\\approx0.804$.\n\n**Example 2:** Prior disease odds $1:99$, a positive test has likelihood ratio 10. One positive gives odds $10:99$, PPV $10/109$. Two positives give $100/199$ only if the second likelihood ratio conditional on the first is also 10.\n\nIf it is 2, probability instead $20/119$. The error from treating repeated correlated measurements as independent can be substantial.\n\n**Example 3:** Uniform prior on coin bias, observing 7 heads in 10 trials yields Beta$(8,4)$ posterior, predictive head probability $2/3$. The empirical proportion 0.7 is not identical to the posterior mean; the prior contributes two pseudo-counts here.",
  "f622e8bd0c398535abb6c92cc9a2a8d9634b1649b3637684fef9724665ffe113": "The probability space describes elementary uncertainty, but scientific questions often concern a numerical quantity: number of cases, survival time, total cost. A random variable translates outcomes into numbers.\n\nDistinguish a function from a realised value, and distinguish the underlying sample space from the distribution of that function.",
  "3fb6ca658ae96f78f9610f8cbc2dcd749f3d711b0181bf37fbff30b680ed40f3": "**A random variable is a function.**\n\nA real-valued random variable is a measurable function\n\n$$\nX:(\\Omega,\\mathcal F)\\to(\\mathbb R,\\mathcal B(\\mathbb R)).\n$$\n\nHere $\\mathcal B(\\mathbb R)$ is the Borel sigma-algebra generated by open intervals. Measurability means that, for every real $x$,\n\n$$\n\\{\\omega:X(\\omega)\\le x\\}\\in\\mathcal F.\n$$\n\n**The induced law.** The law of $X$ is a probability measure on the real line. For every Borel set $B$,\n\n$$\nP_X(B)=P(X\\in B)=P(X^{-1}(B)).\n$$\n\nIt is determined by the cumulative distribution function (CDF):\n\n$$\nF_X(x)=P(X\\le x).\n$$\n\n**Support and realised values.** The support describes where the distribution is concentrated; topological support may contain points with zero individual probability. The realised value $x$ is a number, not a random variable.\n\nTwo distinct maps may have identical distributions without being equal or independent.",
  "318f30b449860c2e169cd49d276780e5b66c0bdc94b8b615fe41d6dcd0c7c035": "For disjoint Borel sets $B_i$, their preimages under $X$ are disjoint and measurable. Also $X^{-1}(\\cup_i B_i)=\\cup_i X^{-1}(B_i)$ and $X^{-1}(\\mathbb R)=\\Omega$.\n\nThus nonnegativity, normalisation and countable additivity follow directly from the original measure. This establishes why probabilities can be calculated from a distribution without enumerating the original outcomes.\n\nMeasurability also guarantees that $g(X)$ is a random variable for Borel-measurable $g$, because $(g\\circ X)^{-1}(B)=X^{-1}(g^{-1}(B))$. Polynomial, continuous and indicator functions of Borel sets are examples.",
  "342cd007136af5cc439311794fbe8c3af3cfa591f695d97605b17c3e82cfab84": "**Example 1:** Two fair independent coins, $X=$ number of heads. The preimages of 0,1,2 have sizes 1,2,1, so masses are 1/4,1/2,1/4. The law is not uniform across its support.\n\n**Example 2:** Let $U$ be uniform on $[0,1]$, $X=\\mathbf1_{\\{U<0.3\\}}$. Then $P(X=1)=0.3$, $P(X=0)=0.7$. A continuous experiment induces a discrete variable. Conversely no function of a finite experiment can have an absolutely continuous law, since its image is finite.\n\n**Example 3:** Let $U$ uniform, $V=1-U$. Both have the same uniform law, but $U+V=1$ deterministically. If instead $W$ is independent uniform, $U+W$ is variable.\n\nEqual marginal laws do not identify a joint distribution. This distinction matters when simulating repeated measurements or matched observations.",
  "86a221faa0f56e7307bf9a9c0bc89a9134a1ab153969e23d8826c6968ba9675a": "A lifetime $T$ may be observed only up to a censoring time $C$; the recorded time $Y=\\min(T,C)$ and indicator $\\Delta=\\mathbf1_{\\{T\\le C\\}}$ are functions of the latent pair. The distribution of $Y$ generally differs from that of $T$.\n\nA model for recorded times alone cannot necessarily identify the scientific target. This illustrates why defining variables as functions of the experiment precedes inference.",
  "ac344611b013314820e4f99cb4f2b7b52bcadd6c96ac577dc8e65fea10ee8c1a": "A discrete random variable has a finite or countably infinite set $S$ with $P(X\\in S)=1$. Its PMF $p_X(x)=P(X=x)$ satisfies $p_X(x)\\ge0$ and $\\sum_{x\\in S}p_X(x)=1$.\n\nFor any Borel event $B$, $P(X\\in B)=\\sum_{x\\in S\\cap B}p_X(x)$. Values outside $S$ have mass zero. Conversely any such PMF constructs a probability law on the countable set by assigning masses to singletons and summing.\n\nThe CDF is $F(x)=\\sum_{s\\le x}p_X(s)$. For integer support, $P(a\\le X\\le b)=F(b)-F(a-1)$; this formula should not be used unchanged for noninteger support.",
  "71da1449971b676d1dcb48c2d947e8592c924cbbc0f0acd4a10fcf59aba38556": "If $p(k)=c w_k$ with $w_k\\ge0$ and $0<\\sum w_k<\\infty$, normalisation gives $c=(\\sum w_k)^{-1}$. For $p(k)=c r^k$, $k\\ge0$, $0\\le r<1$, geometric-series identity yields $c=1-r$.\n\nIts tail $P(X\\ge m)=\\sum_{k=m}^\\infty(1-r)r^k=r^m$. Derive the geometric sum by multiplying partial sum by $1-r$, then taking the limit. A divergent weight series cannot be normalised with positive $c$.\n\nFor a discrete nonnegative integer $X$, the indicator identity $X=\\sum_{k\\ge1}\\mathbf1_{\\{X\\ge k\\}}$ also yields the useful tail expectation formula in L15.",
  "b483cb56f56cb518ce29805c8e29ddb64a0992514a4f5f6f42c78f004045a9d5": "Suppose a dataset retains only positive counts. The observed law is $p(k\\mid X>0)=p(k)/(1-p(0))$, $k>0$. Simply deleting the zero category without renormalising produces an invalid PMF.\n\nTruncation differs from censoring, where an observation may indicate only that the original value exceeds a threshold. Numerical evaluation of an infinite PMF should track omitted tail mass; rounding small values to zero is not mathematically equivalent to truncation unless explicitly approximated.",
  "2096d1cd697aae075416ae3023d99376619a0d81f87eb8f6fa560d331a95aad7": "A continuous measurement has no meaningful mass at an exact point under an absolutely continuous model. Probability is spread across intervals.\n\nThe distinction between probability and density is essential for correct interpretation of survival time, measurement error and continuous modelling.",
  "cd374e3de7a619765777a9575d9900856f4a52995cd08f105e8c64e0d209b106": "An absolutely continuous law has a nonnegative integrable function $f$ with $\\int_{-\\infty}^\\infty f(x)\\,dx=1$ and $P(X\\in B)=\\int_Bf(x)\\,dx$. Thus $F(x)=\\int_{-\\infty}^x f(u)\\,du$ and $F'=f$ almost everywhere; if $f$ is continuous at a point, equality holds there.\n\nEvery singleton has probability zero. Endpoints may be included or excluded in interval probabilities without changing the result. A density can exceed one because its units are reciprocal to those of $X$.\n\nIt is its integral, not its height, that is bounded by one. Two densities differing only on a set of Lebesgue measure zero describe the same law.\n\nA continuous CDF need not have a density; the Cantor distribution is a standard counterexample.",
  "265598eb776da3dfffff8a78eb20520e8593194397f9ee94e6a61bbd11dd37c7": "For $f(x)=c g(x)\\mathbf1_{[a,b]}(x)$ with $g\\ge0$ and finite positive integral, $c=1/\\int_a^b g(x)\\,dx$. The probability of an interval is a difference of CDF values.\n\nFor short width $h$ around a continuity point, $P(x<X\\le x+h)=f(x)h+o(h)$ as $h\\downarrow0$, by the definition of derivative. This is why $f(x)$ measures local probability per unit length.\n\nUnder units change $Y=cX$ for $c>0$, $F_Y(y)=F_X(y/c)$ and $f_Y(y)=f_X(y/c)/c$, preserving probability while changing density height.",
  "d91da762f6ed1145191df0fdfa8ecfd1b2c5bfda5c0da8a45c25db75a69f7acc": "A continuous latency model may assign $P(T=10)=0$ yet an instrument displays 10 seconds with positive probability. If rounded to nearest second, the record represents $9.5\\le T<10.5$.\n\nThe mass of the recorded value is the integral over that interval. Densities are model-dependent; treating rounded values as exactly continuous can be a useful approximation but may fail with coarse rounding or point masses.",
  "dcac1586773c96c9215c1f93bfcea25e13e858311884970a13698630a2f6e6d2": "$F(x)=P(X\\le x)$ is nondecreasing, right-continuous, and has limits 0 and 1 as $x\\to-\\infty,+\\infty$. Conversely any function with these properties is a CDF (standard Lebesgue–Stieltjes measure existence theorem).\n\nWrite $F(x-)=\\lim_{t\\uparrow x}F(t)=P(X<x)$. Then $P(X=x)=F(x)-F(x-)$ and $P(a<X\\le b)=F(b)-F(a)$. For $0<u<1$ define $Q(u)=\\inf\\{x:F(x)\\ge u\\}$.\n\nThis lower quantile convention handles atoms, plateaus and discontinuities; it does not require $F$ to be strictly increasing. A median is any $m$ with $P(X\\le m)\\ge1/2$ and $P(X\\ge m)\\ge1/2$.",
  "ff71dc156efae8de4cb9e708766bdd84657d03c2acfe229df33a3a560df2c444": "If $x_n\\downarrow x$, events $\\{X\\le x_n\\}$ decrease to $\\{X\\le x\\}$, so continuity from above proves right-continuity. If $x_n\\uparrow x$ strictly, their union is $\\{X<x\\}$, giving the left limit.\n\nMonotonicity follows from nested events; limits at infinity follow from continuity for increasing or decreasing events. For $U\\sim U(0,1)$, right-continuity and monotonicity give $Q(u)\\le x$ iff $u\\le F(x)$.\n\nTherefore $P(Q(U)\\le x)=P(U\\le F(x))=F(x)$. This proves inverse-transform sampling, including discrete laws.",
  "34959be359bac3e8e01a387124465946fdad90862f72ebdcf38bc8100facff0e": "For a finite ordered support, cumulative masses and a binary search locate the first cumulative value at least $u$. With $[0.2,0.5,1]$ and $u=0.5$, the correct index is the second, not the third.\n\nIn floating-point simulation exact boundary hits may occur due to finite precision; document the quantile convention. Do not confuse sample quantile interpolation rules with a population generalized inverse.\n\nThis matters when checking empirical coverage of discrete prediction intervals.",
  "ed97b6cccdb48ab22f9e8c82254fbcb6e3a3b701b47aa6830e7c6dd559595918": "A healthcare cost may be zero for patients without an episode and positive continuous for those treated. A measurement may be capped at a detection limit.\n\nSuch distributions are neither purely discrete nor absolutely continuous. This chapter develops mixture representations, point masses and continuous components.",
  "9998009090bb97a7a004ce159c381a210d8cb6373cccbfa93575a394d580b23a": "**Example 1:** With probability 0.4, cost is zero; otherwise cost is exponential with mean 100. $P(X>200)=0.6e^{-2}$, mean 60, variance $0.6(10000)+0.4(0.6)(10000)=8400$. Median solves $0.4+0.6(1-e^{-m/100})=0.5$, giving $m=100\\log(1.2)$.\n\n**Example 2:** Let latent $T$ be exponential rate 0.5 and observed $Y=\\min(T,3)$. On $(0,3)$ density $0.5e^{-0.5y}$; at 3 mass $e^{-1.5}$. $F_Y(y)=F_T(y)$ for $y<3$, equals one for $y\\ge3$. This is administrative censoring of the recorded time, not truncation of the population.\n\n**Example 3:** A measurement rounded to integer units has a countable set of atoms even if the underlying variable has a smooth density. A device reporting values below threshold as zero and retaining exact values above has a mixed law.\n\nThe mass at zero is the probability of the entire suppressed interval.",
  "7bbba29b2ccb6158425cc81d9fa465d59e7ff4244c1b5c3b81a0900b1fb8e810": "In a hurdle model, a binary mechanism determines zero versus positive; conditional on positivity a separate distribution describes magnitude. A zero-inflated count model instead mixes a structural zero with a count distribution that can itself produce zeros.\n\nFor a zero-inflated Poisson with mixing probability $\\pi$, $P(X=0)=\\pi+(1-\\pi)e^{-\\lambda}$, not simply $\\pi$. The observational distribution may not identify individual component membership.\n\nIn inference one must distinguish latent classes from measured outcomes.",
  "249c353e682fb6ae11bba4b9befd9c9881b13f82304437e42b4ad8058aec903c": "Expectation is a population functional, not necessarily the most likely outcome or even a possible outcome. It is the central bridge between probability, prediction, risk and estimation.\n\nWe develop discrete and continuous definitions, linearity and existence, and show why long-run averages require assumptions beyond a formal integral.",
  "455125f2d398de2ec21662b76d38d09be31c6cd5945217053e0e36bf07d4bbff": "For discrete $X$, $E[X]=\\sum_x xp_X(x)$ when $\\sum_x |x|p_X(x)<\\infty$. For a density use $E[X]=\\int x f_X(x)dx$ when $\\int |x|f_X(x)dx<\\infty$.\n\nMore generally decompose $X=X^+-X^-$ with nonnegative parts. If both expectations are infinite, the expectation is undefined; if only one is infinite, an extended expectation exists.\n\nThe law of the unconscious statistician (LOTUS) states $E[g(X)]=\\sum_xg(x)p_X(x)$ or $\\int g(x)f_X(x)dx$, with the corresponding existence conditions. No transformed density is necessary.\n\nIf $g\\ge0$, extended expectation may be infinite. Indicator expectation equals event probability.",
  "88ba19a539b449933a45d478771327d817fd64205ba76e7619a6f69ad832bf00": "If action A has losses 0 with probability 0.9 and 100 with probability 0.1, expected loss is 10. Action B with constant loss 12 has larger mean but smaller variability.\n\nChoosing by expected loss implicitly assumes an appropriate loss function; risk sensitivity or tail constraints may change decisions. An expectation is not a guarantee.\n\nIn a clinical model, expected total cost equals sum of patient-level expected costs regardless of dependence, but uncertainty of the total depends on covariance.",
  "02cfaf015a2529c94e7f5ad1144d74f122707062886cc3cf228a082f7bddb486": "Two populations with equal expectation may have very different dispersion. Variance measures mean squared deviation, and standard deviation restores the original units.\n\nIts mathematical value comes from quadratic expansions and covariance terms; its interpretive limitations include outlier sensitivity and the need for finite second moments.",
  "1ef3286e39ef5391c1d6bcd926b16b33007e3f14ef48946f8f0c37385028a330": "Computing $E[X^2]-E[X]^2$ from floating-point data with large location and small variance can cause cancellation. Centred calculations or stable online algorithms are preferable.\n\nThe population variance here uses the true mean; sample variance with denominator $n-1$ is a distinct estimator developed in L46. Variance is in squared units, so reporting it as a typical deviation can mislead.\n\nFor heavy-tailed laws variance may not exist even when mean exists; interquantile ranges remain meaningful in such settings.",
  "5cb4b94739ef19bfc347c692727cb50ae0da60649c142f154e995c976675d9b7": "Raw moment $m_r=E[X^r]$ for integer $r\\ge1$ exists as a finite real number when $E|X|^r<\\infty$. Central moment $\\mu_r=E[(X-\\mu)^r]$. With $\\sigma>0$, skewness $\\gamma_1=\\mu_3/\\sigma^3$ and kurtosis $\\beta_2=\\mu_4/\\sigma^4$; excess kurtosis subtracts 3.\n\nThese are standardized shape descriptors, not direct measures of the probability in any fixed tail interval. Finite $r$th absolute moment implies all smaller positive absolute moments, since $|x|^s\\le1+|x|^r$ for $0<s<r$.\n\nThe reverse implication fails. Moments may not determine the distribution without additional conditions; moment generating functions finite near zero provide one useful sufficient condition.",
  "8b352da281b63eb8167ba503bea638a359819056b2772f0cce666bb6339264f8": "Expand the binomial to get $\\mu_r=\\sum_{j=0}^r\\binom rj(-\\mu)^{r-j}m_j$ with $m_0=1$. Hence $\\mu_3=m_3-3\\mu m_2+2\\mu^3$, $\\mu_4=m_4-4\\mu m_3+6\\mu^2m_2-3\\mu^4$.\n\nSymmetry about mean forces odd central moments to vanish when finite, by replacing $X-\\mu$ with its negative in distribution. For $Y=aX+b,a\\ne0$, standardized skewness changes sign when $a<0$, kurtosis stays unchanged.\n\nJensen or Cauchy–Schwarz gives $E[(X-\\mu)^4]\\ge\\sigma^4$, so kurtosis is at least one.",
  "0558648e649a89d278903f9dd1e121246b30a123ad6e3b5629c6a393afbf23cf": "**Example 1:** Bernoulli$(p)$, $q=1-p$. Third central moment $pq(q-p)$ and fourth $pq(q^3+p^3)$ by summing two outcomes. Skewness $(1-2p)/\\sqrt{pq}$ and kurtosis $(1-3pq)/(pq)$, for $0<p<1$. When $p=0.5$, skewness 0 and kurtosis 1.\n\n**Example 2:** Uniform on $[-1,1]$: even raw moments $1/(r+1)$, odd zero. Variance $1/3$, fourth moment $1/5$, kurtosis $9/5$, excess $-6/5$.\n\n**Example 3:** Pareto with density $\\alpha x^{-\\alpha-1}$ for $x\\ge1$, $\\alpha>0$. Moment integral $\\alpha\\int_1^\\infty x^{r-\\alpha-1}dx=\\alpha/(\\alpha-r)$ when $r<\\alpha$, diverges for $r\\ge\\alpha$.\n\nWith $\\alpha=2.5$, mean and variance finite, third absolute moment infinite; skewness is not a finite descriptor.",
  "c53cdf8337eef1dfdc15841b14dc361d29c234305aa7047c430adf8a1f463793": "Different laws can share means and variances: standard normal and equally likely $-1,1$ both have mean zero and variance one, but the second has finite support. Even all raw moments need not uniquely determine a distribution (lognormal is a classical moment-indeterminate example).\n\nIn empirical data a few extreme values can dominate high-order moments. Use quantiles, distribution plots and scientific mechanisms alongside moments rather than equating kurtosis with a universal tail ranking.",
  "07d2196bac10e792323b0d499fd2f966164ac03ded5fa6609649aec52db12165": "For nonnegative integer $X$, $G_X(s)=E[s^X]=\\sum_{k\\ge0}p_k s^k$, with $s^0=1$. It converges absolutely for $|s|\\le1$. The coefficient of $s^k$ is $p_k$; derivatives at zero recover $G^{(k)}(0)/k!$.\n\nAt $s=1$ from the left, finite moments yield $G'(1)=E[X]$ and $G''(1)=E[X(X-1)]$. For real $X$, $M_X(t)=E[e^{tX}]$ where finite. If finite on an open interval about zero, differentiation under expectation gives $M_X^{(r)}(0)=E[X^r]$ and the MGF uniquely determines the distribution (standard uniqueness theorem).\n\nA function only finite at zero is not an MGF in this uniqueness sense.",
  "791113fb5ee9367a479dd83ea3c076125de1448f2fdef970067ab3f8f25f271f": "For independent $X,Y$, $M_{X+Y}(t)=E[e^{tX}e^{tY}]=M_X(t)M_Y(t)$ wherever both finite. Similarly PGFs multiply for independent nonnegative integers.\n\nProduct coefficient at $s^k$ is $\\sum_{j=0}^k p_X(j)p_Y(k-j)$, the discrete convolution. Differentiation inside the PGF is justified inside its convergence disk by power series theory; letting $s\\uparrow1$ in nonnegative derivative sums uses monotone convergence.\n\nFor the MGF near zero, exponential integrability on either side dominates polynomial factors locally: $|x|^r e^{tx}$ is bounded by a constant times $e^{\\delta x}+e^{-\\delta x}$ on a smaller interval. Dominated convergence justifies differentiation.",
  "44f64e6b0f4d3922ebbe2bd753b0d57631123cd03beadfc42d41cde0a438e596": "The cumulant generating function $K(t)=\\log M(t)$ exists near zero if the MGF does. Its first derivative at zero is mean, second variance, third central moment.\n\nIndependent sums have additive cumulants. For a lognormal variable all positive integer moments are finite, but $E[e^{tX}]=\\infty$ for every $t>0$; exponential growth dominates the normal density in the log scale.\n\nThus differentiating a formal power series without convergence may be invalid. Characteristic functions in L19 avoid exponential moment requirements.",
  "1fb6baac4ccdc231d27875d2177a25c09843c13d750d8077da632036ab1e56b8": "Characteristic functions encode every probability distribution, including heavy-tailed laws without finite expectation. They are central to modern probability proofs, including convergence in distribution and the central limit theorem.\n\nWe introduce their basic properties while clearly identifying deeper uniqueness and inversion results as theorems.",
  "049f1f5873dfb2a86e24f31d48ba4f73cdeb0a0fa661115b3efc6873380fd1b1": "The characteristic function is $\\varphi_X(t)=E[e^{itX}]=E[\\cos(tX)]+iE[\\sin(tX)]$ for real $t$. Since $|e^{itX}|=1$, it always exists and satisfies $|\\varphi_X(t)|\\le1$, $\\varphi_X(0)=1$, $\\varphi_X(-t)=\\overline{\\varphi_X(t)}$.\n\nDominated convergence implies continuity. It uniquely determines the law (Fourier uniqueness theorem). For independent sums $\\varphi_{X+Y}=\\varphi_X\\varphi_Y$.\n\nIf $E|X|^r<\\infty$, $\\varphi_X^{(r)}(0)=i^rE[X^r]$; existence of derivatives is not a blanket converse to all moment conditions.",
  "135ebbbc6cd33d289669110631f26eb10542370df0d16c42932fc3296cd1736c": "For $Y=aX+b$, $e^{itY}=e^{itb}e^{iatX}$, hence $\\varphi_Y(t)=e^{itb}\\varphi_X(at)$. To show continuity at $t$, take $t_n\\to t$; the integrand converges pointwise and is bounded in modulus by one, so dominated convergence applies to real and imaginary parts.\n\nFor an integrable $X$, $|(e^{ihX}-1)/h|\\le|X|$ by the integral representation $e^{iu}-1=\\int_0^u i e^{iv}dv$. Dominated convergence gives $\\varphi'_X(t)=E[iXe^{itX}]$.\n\nHigher derivatives follow with higher absolute moments. Lévy's continuity theorem (stated) connects pointwise characteristic function convergence to distributional convergence when the limit is continuous at zero.",
  "cf98b6376c1393b03c957c8f320ad5fb7c00db9f1a990acf0982dc55663d34a3": "**Example 1:** Symmetric $X\\in\\{-1,1\\}$, $\\varphi=(e^{it}+e^{-it})/2=\\cos t$. Derivative zero at 0, second derivative -1 confirms mean 0 and variance 1.\n\n**Example 2:** Uniform $[-a,a]$, $a>0$, integration gives $\\varphi(t)=\\sin(at)/(at)$ for $t\\ne0$, continuous value 1 at zero. Expansion $1-a^2t^2/6+O(t^4)$ implies variance $a^2/3$.\n\n**Example 3:** Standard Cauchy has characteristic function $e^{-|t|}$ (Fourier integral result, not proved here). It is continuous but nondifferentiable at zero, consistent with undefined mean.\n\nStandard normal has $e^{-t^2/2}$, smooth and differentiable; normal derivation in L28. Characteristic functions distinguish the two even when a mean-based summary fails.",
  "842792e90aadaf7ff16583be5bfa1c7b0df607212ae8e69ed058e072109ca9f1": "A Bernoulli variable records one success or failure, not necessarily a desirable event. A binomial variable counts successes among a fixed number of independent trials with identical success probability.\n\nThese models are useful for quality control, clinical outcomes and response rates. The distinction between a binary observation and its total is fundamental: $p$ describes an individual risk, while the distribution of the total describes sampling uncertainty.\n\nA fixed sample size, common probability and independence are modelling assumptions, not consequences of observing binary data.",
  "341187c54004683405a8a2c89c55004c784d6f8f4605f64d6b3cee4fa7db8c4c": "**Example 1.** In 10 independent trials with $p=0.2$, exactly two successes has probability $45(0.2)^2(0.8)^8=0.301989888$. At least one occurs with probability $1-0.8^{10}=0.8926258176$. The expectation 2 is not a prediction that the realised count is exactly 2.\n\n**Example 2.** A batch contains 20 independently manufactured items with defect probability 0.03. Probability the batch passes a rule allowing at most one defect is $0.97^{20}+20(0.03)0.97^{19}$.\n\nUsing the complement, the rejection risk is about 0.120. The rule operates on the count, not the expected number of defects.\n\n**Example 3.** Two independent groups contain 6 and 9 individuals with identical event risk 0.4. Their counts sum to $\\operatorname{Bin}(15,0.4)$ because the combined 15 trials satisfy the same assumptions.\n\nWith different group risks, the sum generally is not binomial; the PGF becomes the product of two distinct factors.\n\n**Example 4.** For a sample proportion $\\hat p=X/n$, $E(\\hat p)=p$ and $\\operatorname{Var}(\\hat p)=p(1-p)/n$. At $p=0.5,n=100$, the SD is 0.05. Quadrupling $n$ halves the SD. This explains the square-root rate of precision without yet invoking confidence intervals.",
  "d90d30c8aec383222f77945ae833c4725b2f16dfafca931307079ac888928434": "A clinical response count may violate the common-risk assumption if baseline disease severity differs between individuals. Independent but heterogeneous Bernoulli trials give a Poisson-binomial count with mean $\\sum p_i$ and variance $\\sum p_i(1-p_i)$.\n\nCorrelated responses can arise from household clusters or shared treatment centres; variance additionally includes pairwise covariances. Sampling a fixed number without replacement from a finite population leads to a hypergeometric law instead.\n\nAn observed count alone cannot identify these mechanisms. Examine study design and conditional versus marginal risks before fitting. A normal or Poisson approximation is a computational choice, not a justification of the binomial assumptions.",
  "c7a49f7a0a9d2655a680ddc68c85db23280f9a528d393535f0ab1afdc053f7f5": "In reliability testing or sequential screening, the experiment may terminate at a success. The random quantity is now the length of a sequence, not a count within a fixed sample.\n\nGeometric and negative binomial laws share the Bernoulli process assumptions, but differ in the stopping rule. Confusing the number of trials with the number of failures produces an off-by-one error in both support and expectation.\n\nWe use trial-count conventions first and explicitly convert to failure counts.",
  "b9a086c33cc58f0e2d47b2040e9d5ca282e890efc8e0be04ed397ea8922c395e": "**Example 1.** With response probability 0.25, first response exactly on attempt 4 has probability $0.75^3(0.25)=0.10546875$. Waiting more than four trials has probability $0.75^4$. The expected number of trials is 4, but long waiting times remain possible.\n\n**Example 2.** A tester stops after the third failure, treating failure as the event of interest with probability 0.1. Probability stopping on trial 8 is $\\binom72(0.1)^3(0.9)^5=0.01240029$.\n\nExpected stopping time is 30 and variance 270. Event naming does not change the mathematics.\n\n**Example 3.** Suppose $T_4$ is the trial of fourth success at $p=0.4$. The event $T_4\\le10$ is equivalent to at least four successes in the first 10 trials. Compute $1-\\sum_{j=0}^3\\binom{10}{j}0.4^j0.6^{10-j}$. This duality often simplifies cumulative probabilities.\n\n**Example 4.** A count of failures has mean 12 and variance 36 under a negative binomial model. Since $v=\\mu+\\mu^2/r$, solve $r=144/24=6$ and $p=r/(r+\\mu)=1/3$. The fit implies overdispersion relative to Poisson, not necessarily a literal waiting-time experiment.",
  "b8be0e6dafa1b54e47b712a362a23295658cc480e990544516a493faefd60d72": "If previous attempts change the machine, patient or measurement conditions, the conditional success probability changes with history. For deterministic attempt-specific hazards $p_k$, $P(T>n)=\\prod_{k=1}^n(1-p_k)$; a geometric law requires constant hazard.\n\nIf a latent risk varies between individuals but is fixed within each individual, conditional waiting can be geometric while marginal waiting is not memoryless. Observing many failures shifts the posterior toward low-risk individuals.\n\nThis is an important link to selection and frailty models. A geometric law is discrete; the exponential is its continuous-time memoryless counterpart.",
  "3584159829d682de8d6af83c3e1378f675b8dcfc1af9bcac8907e6ae499a8737": "Sampling without replacement is common in audits and surveys. The success probability on any one randomly ordered draw is the population proportion, but successive draws are dependent.\n\nThe hypergeometric law accounts for that dependence exactly. It is also the conditional distribution underlying a two-by-two table with fixed margins.\n\nHere the population is fixed; uncertainty comes from random selection, not a stochastic model for the population's composition.",
  "fd25586ef3155adef72fd0e87207622fac52ebeb9b1e376c48ce4baf16b51468": "**Example 1.** In a shipment of 12 items containing 4 defective items, select 3 without replacement. Exactly one defective has probability $\\binom41\\binom82/\\binom{12}3=112/220=28/55$. At least one defective has probability $1-\\binom83/220=164/220=41/55$.\n\n**Example 2.** A population of 100 has 30 positive records; a random sample of 20 has expected positives 6 and variance $20(0.3)(0.7)(80/99)=3.3939\\ldots$. Under iid binomial sampling variance would be 4.2.\n\nThe difference is meaningful even though individual-draw marginal probabilities match.\n\n**Example 3.** With 20 total patients, 8 responders and 10 randomly assigned to treatment, the number of responders in treatment under a sharp no-effect randomisation model has mass $\\binom8k\\binom{12}{10-k}/\\binom{20}{10}$. An observed count of 7 can be compared to the upper tail over 7 and 8.\n\nConditioning on fixed margins is essential to this calculation; a two-sided exact-test convention requires separate specification.",
  "111090df3ee7886ae402ad037bfceff9f874f76f51292ad11a52451a82196972": "Suppose a survey samples clusters, rather than individuals, without replacement. Uniform sampling of clusters does not give uniform sampling of subsets of people, particularly when cluster sizes differ.\n\nThe hypergeometric formula is valid for a simple random sample of a fixed population, not all finite-population designs. Nonresponse or biased selection also invalidates it.\n\nIn epidemiologic or experimental inference, a fixed-margin model may follow from randomisation or conditioning, but its interpretation depends on the null hypothesis and assignment mechanism. The model does not itself establish causal effects.",
  "ad18cfa7bc39b639007296407823e7e1f1d623950dc4cc9fdbc2c8854ee45266": "The Poisson law represents counts over a specified exposure, for example events during an hour or defects along a metre of material. Its parameter is an expected count, not a probability.\n\nA count may be Poisson without being generated by a homogeneous Poisson process; process assumptions provide a particular derivation. Distinguish a rate per unit exposure from the integrated mean over the observation region.",
  "86a31edcbd3ce1c8ec85e4a5f94970dd693ae3471426230f506dfc623db833a7": "A basic Poisson count assumes variance equals mean; observed count variance larger than the mean can arise from heterogeneous risks, clustering or dependence. If the conditional mean is a random variable $\\Lambda$, then $\\operatorname{Var}(X)=E\\Lambda+\\operatorname{Var}(\\Lambda)$ under a mixed-Poisson model.\n\nUnequal exposure lengths require different means, not simply pooling raw counts. In a Poisson regression, the log of exposure often appears as an offset, allowing rates to be compared while accounting for observation time.\n\nA point-process interpretation additionally requires assumptions about independent increments and the exposure intensity; these are not established by a marginal goodness-of-fit calculation.",
  "6f1cedb3502daf3dab7a5d749e706a9a06f8d1ebaa01f6c19b25727aa7b9b0a6": "A multinomial model describes the allocation of a fixed number of independently sampled objects among mutually exclusive exhaustive categories. It generalises the binomial and imposes a constant-sum constraint, which forces dependence between cell counts.\n\nWe derive the joint distribution and use it to choose appropriate count models. Categories must be defined consistently; overlapping categories require multiple indicators rather than a multinomial count.",
  "34979b73de6b5a82f1c07940f0fe822c7971ed5f96f9c53b34001ce4927c9bd5": "The joint PGF is $(\\sum p_js_j)^n$. Replacing all $s_j$ in a group by the same argument proves that combined categories also follow a multinomial distribution with summed probabilities.\n\nConditioning on a subtotal $T=X_1+X_2=t$, the split of the first two categories is binomial with success probability $p_1/(p_1+p_2)$ if the denominator is positive. This follows by dividing joint probabilities by the marginal subtotal probability.\n\nA related result: independent Poisson counts with means $\\lambda_j$ conditioned on their total $n$ are multinomial with probabilities $\\lambda_j/\\sum\\lambda_j$. The common exponential factors cancel and the remaining factorial ratio becomes the multinomial coefficient. This links fixed-total and random-total sampling schemes.",
  "997f72f6abbaa2348033fcbd960b9466dcabd4c47430e926cad9bd6ec51802a6": "**Example 1.** Twelve samples fall into three classes with probabilities $(0.5,0.3,0.2)$. The vector $(6,4,2)$ has probability $12!/(6!4!2!)\\,0.5^6 0.3^4 0.2^2$. Its mean vector is $(6,3.6,2.4)$; covariance of the first two counts is $-12(0.5)(0.3)=-1.8$.\n\n**Example 2.** Among 50 observations, the total of categories 1 and 2 is 35, with prior category probabilities 0.2 and 0.5. Conditional on this total, the first category has $\\mathrm{Bin}(35,2/7)$ distribution and conditional expectation 10.\n\nThis does not imply the unconditional mean is 10 for every possible realised subtotal; here $35$ happens to equal the mean subtotal.\n\n**Example 3.** Counts independently Poisson with means $(2,3,5)$ have total Poisson mean 10. Conditioning on 20 observed events yields multinomial probabilities $(0.2,0.3,0.5)$.\n\nBefore conditioning the counts were independent; afterward their sum is fixed and covariances negative.",
  "a0fdedd2cea229e0b15881a494f19f44ee115134a7d06c0654a9798aa6b6c781": "The uniform distribution assigns constant density over a bounded interval, whereas the exponential assigns a decaying density over nonnegative time. Both are foundational for simulation: uniform variables can be transformed into many other distributions.\n\nWe derive their moments, quantile functions and survival behaviour. A density is probability per unit of measurement; changing units changes its numerical height but not probabilities of corresponding events.",
  "a34f9be6c2777ff3d06274d78255d23447b07dff156dc71f3eb77f4db20adb05": "For rate $\\lambda>0$, $T\\sim\\operatorname{Exp}(\\lambda)$ has $f(t)=\\lambda e^{-\\lambda t}$ on $t\\ge0$. The CDF is $1-e^{-\\lambda t}$, survival $e^{-\\lambda t}$ and hazard $h(t)=f(t)/S(t)=\\lambda$.\n\nIntegrate by parts to obtain $E(T)=1/\\lambda$ and $E(T^2)=2/\\lambda^2$, hence variance $1/\\lambda^2$. More generally $E(T^k)=k!/\\lambda^k$ for nonnegative integers, by iterating the integration-by-parts recurrence.\n\nThe MGF integral converges for $s<\\lambda$ and equals $\\lambda/(\\lambda-s)$. The quantile is $-\\log(1-u)/\\lambda$.\n\nThe conditional survival $P(T>s+t\\mid T>s)=e^{-\\lambda t}$ proves memorylessness. Conversely, a nonnegative proper waiting-time law with positive survival and continuous (or right-continuous monotone) survival satisfying the multiplicative identity has $S(t)=e^{-\\lambda t}$: apply the identity first at rational multiples of one unit and extend by continuity or monotonicity.\n\nA zero rate corresponds to infinite waiting, not a proper finite exponential law. If independent $T_i\\sim\\mathrm{Exp}(\\lambda_i)$, minimum survival is the product $\\exp(-t\\sum\\lambda_i)$, proving minimum is exponential with total rate.",
  "539351c24d2e3ad96ca0389e6928557aa7779721b9156c91821d9f2511230964": "**Example 1.** A rounding error modelled as $U(-0.5,0.5)$ has mean zero and variance $1/12$. Probability absolute error exceeds 0.2 is 0.6. The model assumes no preferential positions within the rounding interval.\n\n**Example 2.** A waiting time with mean 10 minutes has rate 0.1 per minute. Probability of waiting beyond 15 minutes is $e^{-1.5}$. Conditional on already waiting 10 minutes, chance of waiting another 15 remains $e^{-1.5}$.\n\nRate expressed per hour is 6; the same probability is $e^{-6(15/60)}$.\n\n**Example 3.** Independent devices fail at rates 0.02 and 0.03 per hour. The first failure occurs at rate 0.05, with mean 20 hours. Probability device 1 fails first is $\\int_0^\\infty .02e^{-.02t}e^{-.03t}dt=0.4$.\n\n**Example 4.** To simulate an exponential draw with rate 2, transform $U=0.9$ into $-\\log(0.1)/2\\approx1.1513$. This is the 90th percentile, not a randomly selected median or expected value.",
  "393896250667b17d6bd77ef9acfd72880205242f32172dfc5dfa44ccb7c04112": "In a homogeneous Poisson process with rate $\\lambda$, $P(T_1>t)=P(N(t)=0)=e^{-\\lambda t}$. The waiting time to the next event is exponential by independent stationary increments.\n\nReal lifetimes often exhibit ageing or early failures, giving nonconstant hazards. A uniform waiting time on an interval also has increasing hazard $1/(b-t)$ as the upper bound approaches.\n\nA model can fit an average waiting time yet fail to describe tail risks; inspect survival curves and the time dependence of risk before interpreting results.",
  "b8c8a76194520615d2fd17b7f71861a8fff3cdfaf7aef6e94982041d3f36d8eb": "Gamma distributions generalise sums of exponential waiting times and are used for positive skewed measurements and heterogeneous count intensities. Unlike an exponential distribution, their hazard can vary with elapsed time.\n\nWe use shape $\\alpha>0$ and rate $\\beta>0$ throughout, with scale $\\theta=1/\\beta$. Explicitly recording this convention is essential because different software and textbooks use different second parameters.",
  "f7e36d7c76ac7b3d860eb70ca9f0e4c5b0738196d94da03832f39b73b7e3511b": "For real $r>-\\alpha$,\n$$E(X^r)=\\beta^{-r}\\frac{\\Gamma(\\alpha+r)}{\\Gamma(\\alpha)}.$$\nThis is obtained by integrating the density after increasing the power of $x$. Thus $E(X)=\\alpha/\\beta$, $E(X^2)=\\alpha(\\alpha+1)/\\beta^2$ and variance $\\alpha/\\beta^2$. Negative moments exist only under the stated condition, an important issue when ratios are involved. The MGF is $(\\beta/(\\beta-t))^\\alpha$ for $t<\\beta$. For independent gamma variables with common rate, multiplying MGFs adds shapes; unequal rates generally do not yield another gamma law. For positive $c$, $cX\\sim\\Gamma(\\alpha,\\beta/c)$ by the density transformation, verifying dimensional consistency.\n\nIn a homogeneous Poisson process the waiting time to event $r$ is a sum of $r$ iid exponential variables, hence $\\Gamma(r,\\beta)$. For integer $r$ its survival is $P(N(t)<r)=e^{-\\beta t}\\sum_{k=0}^{r-1}(\\beta t)^k/k!$.\n\nThis is the Erlang case. For noninteger shapes the density remains valid, but the interpretation changes.",
  "77cda09e61fa68c6ca7c67c92a4ea21f3d1d16970009dd588926d7d17845fe18": "A gamma response is nonnegative, commonly continuous, and its coefficient of variation is $1/\\sqrt\\alpha$. At fixed shape, variance scales with the square of the mean.\n\nThis motivates gamma regression for positive skewed outcomes when variability increases proportionally with mean. It is not suitable for data with a genuine atom at zero unless extended to a mixture or hurdle model.\n\nThe chi-square family is a gamma special case. A gamma prior for a Poisson rate leads to a gamma posterior when exposures are known; marginalising the rate gives a negative binomial count. These are distinct uses of the same mathematical family.",
  "6420122001ea104c54e52a21a75bc6d36b31dfa65d91afe1a70c000167ff80ef": "The beta family models a variable restricted to the unit interval, such as an uncertain probability, proportion or fraction. It is distinct from a binomial count divided by its sample size, which remains discrete.\n\nShape flexibility includes uniform, skewed, unimodal and U-shaped densities. It is especially useful in Bayesian probability because its form is conjugate to Bernoulli/binomial sampling.",
  "badb89e0d83a6d860b071d07b80e001a3b389b56ef2bd1e21356b7c4763c97f5": "For $r>-a$, $E(U^r)=B(a+r,b)/B(a,b)$. Using gamma recurrences,\n$$E(U)=\\frac{a}{a+b},\\quad E(U^2)=\\frac{a(a+1)}{(a+b)(a+b+1)},$$\n$$\\operatorname{Var}(U)=\\frac{ab}{(a+b)^2(a+b+1)}.$$\nIf $a=\\mu\\kappa,b=(1-\\mu)\\kappa$, variance is $\\mu(1-\\mu)/(\\kappa+1)$. The concentration $\\kappa$ governs uncertainty at a fixed mean. The gamma transformation above also shows that for independent gamma variables $X,Y$ with common rate and shapes $a,b$, $U=X/(X+Y)$ and $S=X+Y$ are independent, with $U$ beta and $S$ gamma. Independence follows from factorisation of their joint density.\n\nIf $p\\sim\\mathrm{Beta}(a,b)$ and data consist of $k$ successes among $n$ conditionally iid Bernoulli trials, the likelihood is proportional to $p^k(1-p)^{n-k}$. Multiplying prior by likelihood gives posterior $\\mathrm{Beta}(a+k,b+n-k)$; the normalising constant follows from the beta integral.\n\nThe marginal count mass is $\\binom nk B(a+k,b+n-k)/B(a,b)$ (beta-binomial). Bayesian prior parameters represent a mathematical prior, not automatically literal historical observations.",
  "f904adea0087195377050e8824846581aa46523e17f3ea29106970ecefce14d9": "Observed proportions equal to exactly zero or one can occur because of finite counting, measurement limits or a genuine endpoint mass. A continuous beta model assigns zero probability to these exact values; a binomial likelihood or a zero/one-inflated model may be more suitable.\n\nFor shared uncertain $p$ and conditionally iid binary observations, marginal observations are positively correlated with covariance $\\operatorname{Var}(p)$, explaining extra-binomial variability. Posterior uncertainty and future individual variability are distinct: a concentrated posterior about $p$ does not imply the next binary outcome is deterministic.",
  "f74cb19aa4e2f279ee8789a4ff94b243e95dc7a8d0e06e993d6d86553cf9226f": "The normal distribution is central to probability, measurement error and large-sample inference. Its importance comes partly from closure under independent sums and the central limit theorem, not from a claim that all data are bell-shaped.\n\nA normal variable takes any real value; when modelling nonnegative outcomes the probability of impossible negative values must be considered. We derive normalisation, moments, standardisation and exact computations.",
  "1504e8f80c04230101e482fd84eb6bb90393a2ca7d381d396fc5d51df6e291ac": "The familiar 68–95–99.7 rule follows from $2\\Phi(k)-1$ for $k=1,2,3$, approximately 0.6827, 0.9545 and 0.9973. It is a property of the Gaussian, not a universal distribution-free statement.\n\nNormal probability plots and residual diagnostics help assess Gaussian assumptions but cannot establish independence. A mixture of two normal populations can be bimodal even though each subgroup is normal.\n\nThe CLT concerns normalisation of sums under conditions, not the shape of the original individual data.",
  "69a53b6dfae668f27682c85679d33fe80fb9cd23ce61758cd665e56f91bda1d9": "The chi-square, Student t and F distributions arise when squaring, standardising and comparing independent normal quantities. They underpin exact classical sampling theory.\n\nTheir degrees of freedom encode independent information after estimating constraints, not sample size by default. We derive the families from their defining random variables and clarify their domains, tails and moment conditions.",
  "30dee6bc333a3b25675e671cbdca828d20f5d0ffd26d04f00c5999b7687152ee": "Let $Z_i$ be iid standard normals. Then $V=\\sum_{i=1}^\\nu Z_i^2\\sim\\chi^2_\\nu$ for positive integer $\\nu$. Transforming $Z^2$ using the two inverse branches $\\pm\\sqrt v$ gives density $v^{-1/2}e^{-v/2}/\\sqrt{2\\pi}$, a gamma shape $1/2$ rate $1/2$.\n\nGamma additivity proves $\\chi^2_\\nu=\\Gamma(\\nu/2,1/2)$, which extends to any positive real degree parameter. Mean $\\nu$, variance $2\\nu$, MGF $(1-2t)^{-\\nu/2}$ for $t<1/2$.\n\nIndependent chi-square variables add degrees of freedom. In a normal sample, the standardised residual sum of squares after estimating the mean has $n-1$ degrees, derived through orthogonal projection in L46.",
  "229c76d2b9e4271d22f6a5a1b00ce42ecb81642d7850f2a5278776b1d0f80ef6": "Chi-square is not automatically the sampling law of every sum of squares. Normality, standardisation and independence (or a suitable orthogonal projection) justify exact construction.\n\nA t statistic is exact for the normal iid sample mean when the variance is estimated by the usual sample variance; other uses may be asymptotic or rely on approximated degrees of freedom. F tests for variance ratios depend strongly on normality.\n\nHeavy tails or outliers may invalidate exact sampling claims. Later inference courses distinguish these theoretical distributions from test statistics that only approximately follow them.",
  "f34e9f9769ad5c69dffa95c80c651fbc7939326ed80304d7ad86832e4eb42015": "A single parametric family rarely describes every phenomenon. Weibull distributions allow time-dependent hazards, lognormal distributions model multiplicative variation, and Cauchy distributions demonstrate that a proper distribution can lack both mean and variance.\n\nThis lesson emphasises support, mechanism, tail behaviour and the implications for estimation rather than memorising density formulas alone.",
  "b464cb4594dcff940d7ca8f8fe233f6b128db0f0fad7fc0d504459bae02ad228": "If $Y\\sim N(\\mu,\\sigma^2)$ and $X=e^Y$, then for $x>0$,\n$$f_X(x)=\\frac1{x\\sigma\\sqrt{2\\pi}}\\exp[-(\\log x-\\mu)^2/(2\\sigma^2)].$$\nUsing the normal MGF, $E(X^r)=e^{r\\mu+r^2\\sigma^2/2}$ for all real $r$. Median $e^\\mu$, mean $e^{\\mu+\\sigma^2/2}$, mode $e^{\\mu-\\sigma^2}$, variance $(e^{\\sigma^2}-1)e^{2\\mu+\\sigma^2}$. Although all positive integer moments exist, the lognormal MGF is infinite for every positive argument: $e^{tx}$ eventually dominates the lognormal decay. Moment existence alone does not guarantee a local MGF.\n\nStandard Cauchy has density $1/[\\pi(1+x^2)]$ on the real line and CDF $1/2+\\arctan(x)/\\pi$. It can be generated as the ratio of two independent standard normals, since $T_1=Z_1/|Z_2|$ has the same law by symmetry.\n\nIts tails are proportional to $x^{-2}$ in density, making $\\int |x|f(x)dx$ divergent; symmetry is not enough to define the mean. The characteristic function is $e^{-|t|}$ (Fourier inversion result); products show the mean of iid standard Cauchy variables is itself standard Cauchy for every sample size. This illustrates failure of the usual finite-mean LLN assumptions.",
  "e0fe6e1bc6033510aac371a24a061e6446d2518d59853d645d68331de5693c6a": "Consider the measurement process before fitting: multiplicative error motivates lognormal; waiting until a mechanism fails with changing hazard motivates Weibull; aggregation of positive quantities can motivate gamma. These are hypotheses, not automatic rules.\n\nCompare empirical CDFs, quantiles, tail predictions and domain plausibility; assess censoring explicitly for lifetimes. A censored observation contributes survival probability rather than a density at the censoring time.\n\nExtreme observations may reflect genuine heavy tails, data errors or mixtures; deleting them merely to improve a fit is not justified. Record parameter units and assumptions in research reports.",
  "2ada1129e00b8abdb9ceab181fb0e1c915c932e3eb60554d0acd2c0fbb80f8d4": "A univariate distribution describes one quantity at a time; a joint distribution describes how multiple quantities occur together. In health research, biomarker values and clinical outcomes can each be well characterised marginally while their relationship remains unknown.\n\nJoint laws allow questions about simultaneous events, paired differences, conditional risks and dependence. The support is often a geometrical region rather than a rectangular product of intervals. Constructing that support before integration is essential.",
  "841682614a8ca35e2807ccddc03350d0349a570c1ba71ae761b85d09a2413f09": "For density $f(x,y)=c(x+y)$ on $0<x<1,0<y<1$, normalisation gives $c\\int_0^1\\int_0^1(x+y)dydx=c=1$. For a triangle $0<y<x<1$, constant density must be 2 because its area is $1/2$.\n\nThe order $dy\\,dx$ uses limits $0<y<x$ and $0<x<1$; the reverse uses $y<x<1$ and $0<y<1$. Both describe the same triangle. For nonnegative integrands, Tonelli's theorem permits changing integration order; for signed integrands, absolute integrability is a sufficient condition by Fubini's theorem.\n\nTo compute $E[g(X,Y)]$, sum or integrate $g$ against the joint law, provided its expectation exists. It is generally invalid to compute $E[g(X,Y)]$ using marginal distributions alone, unless $g$ is additive or sufficient dependence information is available.",
  "0c020d3fffdb08f85ec91fd556336314b8ded23cdb0b0899d1c5dd99b57cab89": "For paired measurements, the same participant contributes both values; treating the joint distribution as an independent product discards pairing. For compositional data, a sum constraint can reduce the dimension of support, causing singular covariance or a singular joint law.\n\nIn a survival study the recorded pair of observed time and censoring indicator is mixed discrete/continuous; it cannot be represented by an ordinary two-dimensional density relative to area. Choose a representation suitable for the actual observation model.\n\nSketch support, mark event boundaries, and label whether probability is a sum, area-weighted integral or a mixture.",
  "836b8afc44be11d069ef7cb669791ee35817dfe1f942bb7fed2cc3faea0a06f7": "Marginalisation is the operation of obtaining the distribution of a subset of variables from a joint law. In an applied model, some quantities are measured, others latent or irrelevant to a particular question.\n\nIntegrating out a variable means averaging over its possible values with their joint weights; it is not conditioning on its mean. This operation is central to mixtures, Bayesian prediction and statistical model building.",
  "427a10ed7114d101310479696a107c48f178d38d38abbf66ebc441d59cacbea1": "For discrete $(X,Y)$, $p_X(x)=\\sum_y p(x,y)$ and $p_Y(y)=\\sum_x p(x,y)$. For a jointly absolutely continuous pair, $f_X(x)=\\int f(x,y)dy$, with integration over all $y$ compatible with $x$.\n\nTo derive, for any measurable set $A$, $P(X\\in A)=P((X,Y)\\in A\\times\\mathbb R)=\\int_A[\\int_{\\mathbb R}f(x,y)dy]dx$. Nonnegativity allows Tonelli; thus the bracket is a marginal density.\n\nMarginal CDFs satisfy $F_X(x)=\\lim_{y\\to\\infty}F(x,y)$ and conversely, by continuity of probability for increasing events. This CDF approach is valid even for singular or mixed joint laws.\n\nMarginals normalise because total probability remains one. The marginal support is the projection of joint support, subject to possible zero-density subsets; a nonrectangular joint support requires variable integration bounds.",
  "d2860a149ea0dc21018b13625fefa9619cf5bb7500b1eae9fd625e9ec2322e33": "A treatment's overall outcome risk averages subgroup-specific risks over the subgroup distribution. Comparing populations with different subgroup weights can reverse a conditional pattern (Simpson's paradox).\n\nFor example, risk conditional on disease severity may be lower in one treatment group for each severity class, yet the marginal risk may be higher if severe cases are overrepresented. The arithmetic is governed by total probability; causal interpretation additionally requires a suitable study design and assumptions.\n\nMarginalising a covariate to obtain a population risk must specify which population's covariate distribution supplies the weights.",
  "3ef8d1ce8abb1082e728b1615e10624ca93cd95d03dc732abdcf5e87f3bb36f1": "We now describe the entire probability law of a variable given information about another variable, rather than one event. A conditional distribution is a family of probability measures indexed by the observed value.\n\nConditional models underlie regression, measurement error, prediction and hierarchical probability. When the conditioning variable is continuous, conditioning on a single value cannot be performed by the elementary positive-probability event ratio; density ratios provide a suitable version under absolute continuity.",
  "7bf9e6be80c004ef1288899a9a91ce71fc3fa78a22393b2816419b2cce28e122": "For $f(x,y)=2$ on $0<y<x<1$, $f_X(x)=2x$. Hence $Y\\mid X=x\\sim U(0,x)$, with density $1/x$ on $(0,x)$ for $0<x<1$. Its mean is $x/2$ and variance $x^2/12$.\n\nConversely, $f_Y(y)=2(1-y)$ and $X\\mid Y=y\\sim U(y,1)$, with mean $(1+y)/2$. The direction matters: conditioning on the maximum constrains the smaller variable differently from conditioning on the minimum.\n\nFor continuous conditional CDFs, integrate the conditional density over its support. Bayes' rule for densities reads $f_{X|Y}(x|y)=f_{Y|X}(y|x)f_X(x)/f_Y(y)$ whenever the marginal denominator is positive.\n\nThis is a density statement with parameter units, not a probability mass at $X=x$.",
  "83b5cb2097aab8bb1a1d25ca4917f597dd92449b61e2768c6fd6813e454cd888": "**Example 1.** For joint table $(.30,.20;.10,.40)$, $P(Y=1\\mid X=1)=.40/.50=.8$, whereas $P(X=1\\mid Y=1)=.40/.60=2/3$. This asymmetry mirrors event conditioning.\n\n**Example 2.** In the triangular model, given $X=.8$, $P(Y<.2\\mid X=.8)=.2/.8=.25$. Marginally $P(Y<.2)=\\int_0^{.2}2(1-y)dy=.36$. The conditioning information changes the support.\n\n**Example 3.** Let $X\\sim N(0,1)$ and $Y|X=x\\sim N(2x,1)$. Construct $Y=2X+\\varepsilon$ with independent $\\varepsilon\\sim N(0,1)$. Then $Y\\sim N(0,5)$, whereas the conditional variance is 1.\n\nConditional prediction at $X=1$ has mean 2 and SD 1. A population-level predictive spread is not the same as the residual spread at a fixed covariate.\n\n**Example 4.** For a latent class $C$ with prior probability .2 of class 1 and densities $f_1,f_0$ for measurement $Y$, posterior class probability is $.2f_1(y)/[.2f_1(y)+.8f_0(y)]$. This is a probability for a discrete class conditional on a continuous measurement; the densities enter as relative likelihoods.",
  "156dc9e8fb6e96caa7387a20e514f660d20ff019c0d91fbac05c8903d19ccf2b": "Conditional modelling is not automatically causal modelling. Conditioning on a common effect of two independent causes can create dependence; conditioning on a measured confounder may help under causal assumptions.\n\nA regression conditional mean can be well-defined even if conditional variance depends on covariates. In biomedical models, specify whether covariates are baseline, post-treatment or selected by outcome.\n\nA density at an observation is not a probability of observing exactly that value, but density ratios can update uncertainty about parameters or latent classes.",
  "7b1b1f0aa909674878e26c35ff03ee05789f35df87b4ce652e83a599785bfcd9": "Uncorrelated variables have zero linear association under finite moments; independent variables have no probabilistic dependence whatsoever. The distinction is crucial for simulation, regression assumptions and the distribution of sums.\n\nIndependence is not inferred from unrelated variable names or non-significant correlations. It is a property of the underlying joint law, and model assumptions must be justified using study design or scientific context.",
  "c4686e2cb4a7950f63310bb2c9a56066d75f7bc5833f90d360521af757e4c892": "Random variables $X,Y$ are independent if $P(X\\in A,Y\\in B)=P(X\\in A)P(Y\\in B)$ for all Borel sets $A,B$. Equivalently, their joint CDF factorises $F(x,y)=F_X(x)F_Y(y)$ for every $x,y$.\n\nThe equivalence follows because rectangles $(-\\infty,x]\\times(-\\infty,y]$ generate the product Borel sigma-algebra and determine probability measures. For discrete variables, factorisation of joint masses is necessary and sufficient.\n\nFor absolutely continuous pairs, independence is equivalent to $f(x,y)=f_X(x)f_Y(y)$ almost everywhere. For independent integrable functions $g(X),h(Y)$ whose product is integrable, expectation factorises.\n\nIndependence is symmetric and extends to functions: measurable $g(X),h(Y)$ are independent because their preimage events belong to the corresponding sigma-algebras.",
  "899e7dadf7c7247b4a34e4c679438982ffc479c7189245cef4071df0278895b9": "Suppose $f(x,y)=a(x)b(y)$ on a rectangular support and is zero outside it, with nonnegative integrable factors and total integral one. Let $A=\\int a(x)dx,B=\\int b(y)dy$; then $AB=1$.\n\nMarginals are $a(x)B$ and $b(y)A$, whose product equals the joint density. However, factorising an algebraic expression inside a nonrectangular domain is insufficient: the indicator of that support also matters.\n\nFor triangular support $0<y<x<1$, the marginals $2x$ and $2(1-y)$ are positive throughout the unit square, while joint density vanishes on half of it, so independence fails.\n\nMutual independence of $X_1,\\ldots,X_n$ requires factorisation for all choices of measurable sets, equivalently the entire joint law equals the product law. Pairwise independence does not suffice.\n\nIf $U,V$ are independent fair bits and $W=U\\oplus V$, each pair is independent, yet $W$ is determined by the other two. Hence $P(U=0,V=0,W=0)=1/4$, not $1/8$.\n\nUnder mutual independence, disjoint blocks of variables generate independent measurable functions. This permits grouping summands and proving independence of certain estimators.",
  "7d1ad7e2dd77acf8fe03a73d77230541e77906bbf027a6414bad883d45b100cf": "**Example 1.** Density $f(x,y)=4xy$ on the unit square gives marginals $2x$ and $2y$, so independent. Then $P(X>.5,Y>.5)=(3/4)^2=9/16$.\n\n**Example 2.** Density $f(x,y)=x+y$ on the unit square has marginals $x+.5$ and $y+.5$. Their product is not $x+y$ except at special points.\n\nTo show failure via a positive-measure rectangle, $P(X<.5,Y<.5)=1/8$, but marginal probabilities are each $3/8$, with product $9/64\\ne1/8$.\n\n**Example 3.** Let $X\\sim U(-1,1)$ and $Y=X^2$. Then $E(XY)=E(X^3)=0$ and $E(X)=0$, so covariance zero. But $Y$ is determined by $X$, and $P(Y>.25|X>.5)=1$ versus marginal probability .5. The variables are not independent.\n\n**Example 4.** If $X,Y$ are independent, $X^2$ and $\\sin Y$ remain independent, but $X+Y$ and $X-Y$ need not be. For independent standard normals the latter pair is independent by joint Gaussianity and zero covariance; for independent fair bits the sum and difference exhibit support constraints.",
  "619cb2414e2eb7616791f0e6666a8d778233f0002b490ce44f020fcd2174c7e6": "Conditional independence means that given a third variable, the conditional joint law factorises. Two measurements may be independent conditional on a common latent state yet dependent marginally because they share the state.\n\nConversely, conditioning on a selected event can make originally independent variables dependent. A hierarchical model often assumes conditional iid observations given a parameter, not marginal iid after integrating that parameter out.\n\nExplicitly label the level at which independence is asserted. When testing models on data, lack of detected dependence is not proof of independence, particularly with small sample sizes or nonlinear relations.",
  "128af0f56505b9dcfafee83424d572be7bca49d4ed155013ac09e6e180e5d26f": "Covariance measures how two variables deviate together from their means. Correlation standardises covariance to remove measurement units. Both are powerful but limited summaries: they do not describe every form of dependence and do not identify causal relationships.\n\nThis lesson develops identities, matrix structure and conditions for equality in the correlation bound.",
  "23a06b95fc9afec90fc429fb4412e9357b46b4c213816140c37232a907c5a83d": "Let $U=(X-EX)/\\sigma_X,V=(Y-EY)/\\sigma_Y$. Then $E(U^2)=E(V^2)=1$ and $E(UV)=\\rho$. Nonnegativity of $E[(U-tV)^2]=1-2t\\rho+t^2$ for every real $t$ implies, at $t=\\rho$, $1-\\rho^2\\ge0$.\n\nThus $|\\rho|\\le1$. Equality requires $E[(U-\\rho V)^2]=0$, hence $U=\\rho V$ almost surely. For $\\rho=\\pm1$, the relationship is affine with slope sign $\\rho$ and nonzero magnitude.\n\nThe proof is also a version of Cauchy–Schwarz for centred variables. It does not imply that zero correlation gives independence; zero means orthogonality of two centred functions in an $L^2$ sense, not independence of their sigma-algebras.",
  "b4eb0e557fe84b30b12db90061a8d19785348e287cff0f0d2c565016c8fa3ac8": "Pearson correlation targets linear dependence; rank-based measures can capture monotone relationships but also miss nonmonotone dependence. Covariance is sensitive to scaling and outliers.\n\nIn a bivariate normal model, zero covariance is sufficient for independence, proved by joint density factorisation or the characteristic function. Outside that family, the conclusion does not follow.\n\nConditional and marginal correlations may differ substantially in mixture populations; compare subgroup relationships with the pooled result. Do not interpret correlation as a causal effect without a design and causal assumptions that justify it.",
  "5909a35d2969e13bc632e21e2a1372203359678f9e5947f1d08124871d1d2a47": "Conditional expectation is not merely a numerical mean in a subgroup. $E(Y|X)$ is a random variable depending on the observed $X$ and is a central mathematical object in regression, stochastic processes and Bayesian decision theory. We distinguish $E(Y|X=x)$, a function evaluated at a value, from $E(Y|X)$, the function composed with the random variable.\n\nConditioning reduces information uncertainty in a precise mean-square sense.",
  "c2e35085c2a250c7b14e3236942b71ccaab4e797136184db2ba549f28b5453aa": "For discrete or continuous conditional laws, let $m(x)=E(Y|X=x)=\\sum_y yp(y|x)$ or $\\int yf(y|x)dy$ where defined. Then $E(Y|X)=m(X)$. More generally if $E|Y|<\\infty$, $E(Y|\\mathcal G)$ is a $\\mathcal G$-measurable integrable variable satisfying $E[Y1_A]=E[E(Y|\\mathcal G)1_A]$ for every $A\\in\\mathcal G$.\n\nIt exists and is unique almost surely (a measure-theoretic result). Taking $\\mathcal G=\\sigma(X)$ formalises conditioning on information carried by $X$.\n\nThe defining identity gives $E[E(Y|\\mathcal G)]=EY$ by using $A=\\Omega$. For nested sigma-algebras $\\mathcal H\\subseteq\\mathcal G$, $E[E(Y|\\mathcal G)|\\mathcal H]=E(Y|\\mathcal H)$: the left side is measurable with respect to $\\mathcal H$ and has the required integrals over every event therein.\n\nThis is the tower property. Conditional expectation is linear and permits taking out a known measurable factor when integrability conditions hold; if $Y$ is independent of $\\mathcal G$, then the conditional expectation is constant $EY$.",
  "3f0bf0086b29d9acdd34d183088c87a2a2cb1a3ee66e9b5a44f01b592e4a8e84": "**Example 1.** In the triangular model, $m(x)=x/2$. Total expectation gives $EY=EX/2=1/3$, matching direct marginal integration.\n\n**Example 2.** A patient belongs to class A with probability .7, mean measurement 10, or class B with probability .3, mean 20. The marginal mean is $0.7(10)+0.3(20)=13$. This average is not the prediction at either known class.\n\n**Example 3.** Let $N$ be a nonnegative integer random variable independent of iid integrable $X_i$ with mean $\\mu$, and $S=\\sum_{i=1}^N X_i$, empty sum zero. If $EN<\\infty$, conditional on $N=n$, $E(S|N=n)=n\\mu$.\n\nTherefore $ES=\\mu EN$. If $EN=4$ and each summand mean 3, expected total is 12. This proof uses independence of $N$ and the sequence; general stopping-time results require different hypotheses.\n\n**Example 4.** For $Y=X^2+\\varepsilon$, with independent zero-mean noise and $X\\sim U(-1,1)$, $E(Y|X)=X^2$. The covariance of $X$ and $Y$ is zero, yet a nonlinear predictor reduces MSE relative to a constant. The improvement is $\\operatorname{Var}(X^2)=4/45$.",
  "682b45cd15a6caf8f388f1062ba7be469860a9528ec21788db5f3f46935ee8fc": "In a clinical prediction model, $E(Y|X=x)$ can be interpreted as conditional mean risk if $Y$ is binary. It is not necessarily a causal response under interventions setting $X=x$.\n\nMissingness may change the distribution of observed covariates; prediction for a target population requires that the conditional model and target distribution are appropriate. The tower property is useful for iterated predictions, but interchanging conditioning on different nonnested sets is generally invalid.\n\nState what is observed, what remains random and what sigma-algebra each conditional expectation refers to.",
  "b7871b3961b16c5dc11ee43541ce393768a53401bdcc06dd05defbf5035721ab": "A heterogeneous population can exhibit larger variability than any one subgroup. The law of total variance separates this into within-group variation and variation of conditional means.\n\nIt is the probabilistic foundation of hierarchical models, random effects and overdispersion. We derive the identity through conditional expectation, then apply it to random sums, beta-binomial and gamma–Poisson mixtures.",
  "82d269081979d6553f561cb8a4ebea555e73f61785408381670551750e40305f": "Clustered participants share contextual risks. Conditional independence within clusters given a latent effect does not imply marginal independence.\n\nVariance decomposition quantifies how much variability arises from conditional means versus residual variation, but the decomposition depends on the information set chosen. A high between-group component need not be a causal effect of group membership.\n\nIn health data, modelling exposure or person-time and random effects can be essential for interpreting overdispersion. When a model is intended for future prediction, integrate over unknown group effects for new groups rather than treating estimated group means as certain.",
  "8ebfaa506fe490fb76043bea806654ee0ceff1842cde27b2880f55d2739976e9": "Often the scientific variable is a transformation of another: log concentration, squared error, absolute deviation or a risk score. Knowing the original distribution allows calculation of the derived distribution.\n\nThere are two complementary techniques: map events through the CDF, or transform the density with an inverse derivative. The CDF method is more general and handles discrete, mixed and nonmonotone transformations; density methods can be faster when regularity holds.",
  "53ecad9ab666200f74440e8f5da70cc0983774a87ca4f361363d5c4bbe7391ee": "For a continuous CDF $F$ and $X\\sim F$, $U=F(X)\\sim U(0,1)$; the claim holds even when $F$ has flat parts because those intervals have probability zero. For strictly increasing continuous $F$ it follows immediately from $P(F(X)\\le u)=P(X\\le F^{-1}(u))=u$.\n\nConversely for any CDF define the quantile $Q(u)=\\inf\\{x:F(x)\\ge u\\}$, $0<u<1$. If $U$ is uniform, then $P(Q(U)\\le x)=P(U\\le F(x))=F(x)$ by the quantile identity and right continuity.\n\nThis works for discrete and mixed laws. The probability integral transform in the forward direction is not generally uniform for discrete variables; a randomised version within CDF jumps can restore uniformity.\n\nThese distinctions matter for model checking and pseudorandom simulation.",
  "81e1fe38b45992472fac96eff1d645c5ab2c2ce27addb803ed6341540fa4face": "A mean on a logarithmic scale cannot be exponentiated to obtain the original arithmetic mean without accounting for variation. Jensen's inequality formalises this for convex exponential.\n\nSquaring an error eliminates sign and changes the shape; normal errors yield chi-square-derived quantities. Thresholding and censoring can create atoms, so check whether the observed variable is truly continuous.\n\nIn statistical inference, transformation of a parameter estimate requires distinguishing an exact derived distribution from a first-order delta-method approximation, developed in the inference course.",
  "ac4a659d33095611fd633d49344c818ca2241c615536fc983f915bdea30de6aa": "Sums arise when combining measurements, aggregating counts and averaging data. Even when each summand has a familiar distribution, its sum may not.\n\nConvolution is the exact method for independent sums; transform multiplication can simplify particular families. If dependence exists, the joint law rather than the marginal convolution is required.\n\nUnderstanding this distinction is foundational for sampling distributions.",
  "c99b52e1300eccd6a912c45931cbea27ca3658f011562c800e74a6314b93e06e": "For iid $U(0,1)$ variables, the integrand is 1 wherever $0<x<1$ and $0<s-x<1$. Thus $f_S(s)=s$ for $0<s<1$, $2-s$ for $1\\le s<2$, zero elsewhere.\n\nThe area of the triangular density is one. The CDF is $s^2/2$ below 1 and $1-(2-s)^2/2$ above 1. Convolution of two exponential(rate $\\lambda$) densities on $0<x<s$ gives $\\int_0^s \\lambda^2e^{-\\lambda s}dx=\\lambda^2 s e^{-\\lambda s}$, gamma shape 2.\n\nFor gamma shapes $a,b$ with common rate $r$, convolution integral reduces by $x=su$ to $r^{a+b}e^{-rs}s^{a+b-1}B(a,b)/(\\Gamma(a)\\Gamma(b))$, yielding gamma shape $a+b$. This is an exact density proof of the transform-based additivity result.",
  "82f8f893e9fb8d16cf754945359f0193527574ea16316bbf1b7fbf107babbf77": "Large sums may be approximated by a normal law under CLT assumptions, but exact convolution or transforms remain useful for small samples, heavy tails or rare-event probabilities. Fast Fourier transform methods can accelerate discrete convolution, provided zero-padding prevents circular wraparound.\n\nDependence matters for aggregate risk: shared factors can make extreme totals more likely than predicted by independent convolutions. For paired differences, use the joint distribution of paired observations or the empirical difference model rather than assume independence.",
  "742f44184480916271b468d810632dfea72defe694f9d69876f60934602dbcbb": "Multivariate transformations allow construction of ratios, totals, proportions and polar coordinates. A Jacobian determinant converts local area or volume, ensuring probability mass is preserved.\n\nThe technique is often misapplied when a map is not invertible or when its support is not transformed correctly. We develop the inverse-map formula and use it to derive independent gamma ratios and normal radius distributions.",
  "39f7b3cc4b58a59047d3f9a4bd3a449dd7948c469ca63a6eda0f6a156f0b11ee": "**Example 1.** For independent uniforms on unit square, set $S=X+Y,D=X-Y$. Inverse $X=(S+D)/2,Y=(S-D)/2$, absolute determinant $1/2$. Support requires $0<s+d<2$ and $0<s-d<2$, equivalently $0<s<2$ and $|d|<\\min(s,2-s)$.\n\nJoint density is $1/2$ on a diamond. Marginal $f_S(s)$ is half the cross-section length, recovering the triangular convolution.\n\n**Example 2.** For independent standard normals, set $R=\\sqrt{X^2+Y^2},\\Theta=\\operatorname{atan2}(Y,X)$, with $r>0,0\\le\\theta<2\\pi$. Inverse $(r\\cos\\theta,r\\sin\\theta)$ has absolute Jacobian $r$.\n\nJoint density $(2\\pi)^{-1}r e^{-r^2/2}$ factorises. Angle uniform and radius independent, Rayleigh density $r e^{-r^2/2}$. Therefore $R^2\\sim\\chi^2_2$.\n\n**Example 3.** Independent exponential(rate 1) $X,Y$. Let $Z=X/Y$, $W=Y$. Inverse $x=zw,y=w$, absolute Jacobian $w$. Joint density $we^{-(z+1)w}$ on positive quadrant.\n\nMarginal $f_Z(z)=\\int_0^\\infty we^{-(z+1)w}dw=1/(1+z)^2$, CDF $z/(1+z)$. Although ratio is finite almost surely, its mean diverges. This is a ratio of gamma variables and connects to F families.",
  "e7f0c297df93e115f87c79c79953c4490c7cda27619eccef8cdf5c1fe4b732db": "For a two-dimensional density, changing centimetres to metres changes density by a factor of $100^2$ in the new coordinates, while probabilities of corresponding regions remain unchanged. In Bayesian reparameterisation, prior density on a transformed parameter needs its Jacobian; likelihood as a function of a parameter is not itself a probability density on that parameter.\n\nThe distinction avoids adding a spurious Jacobian when merely re-expressing a likelihood. For a transformation involving proportions whose sum is one, the natural dimension is reduced and a full-dimensional density on all proportions may not exist.",
  "578a772d000c34a987ed73511d25d7f3b94fc1e4869b33be964988723457773f": "The minimum, maximum and middle-ranked observations have distributions different from a generic observation. Order statistics are crucial for sample medians, quantile estimation, tolerance limits and extreme-value analysis.\n\nWe derive their distributions from counting events, then analyse their joint law. We assume iid continuous observations for density formulas; ties in discrete data require separate treatment.",
  "e77e967f7517882b14bea81ca08366b71426a7be6b2c1373630ece25caea9592": "**Example 1.** For 5 iid uniform observations, maximum mean $5/6$ and minimum mean $1/6$. $P(\\max<.8)=.8^5$. Median (third order statistic) is beta(3,3), variance $1/28$.\n\n**Example 2.** For 4 independent exponential(rate 2) lifetimes, first failure time is exponential(rate 8) by minimum survival. Maximum CDF $(1-e^{-2t})^4$. The last failure probability is not obtained by replacing the rate by 8.\n\n**Example 3.** For $n=10$ uniform observations, expected range $9/11$, density $90r^8(1-r)$. Probability range at most $r$ is $10r^9-9r^{10}$ for $0<r<1$ by integration.\n\n**Example 4.** For 7 iid observations from a continuous distribution with population median $m$, the number below $m$ is binomial(7,.5). Thus $P(X_{(2)}\\le m\\le X_{(6)})=P(2\\le B\\le5)=1-2(1+7)/128=7/8$.\n\nThis is a distribution-free coverage calculation for an interval built from order statistics, under the assumptions.",
  "58ae90b05ae9256c0cfc99a1c6685274a1c4b54747100fc52fafea09952480bc": "A maximum tends to increase as the sample size grows even when the underlying distribution remains fixed. Comparing raw maxima across unequal sample sizes can therefore be misleading.\n\nFor reliability, a series system fails at the minimum of component lifetimes; a parallel system that works while any component functions fails at the maximum, under the specified independent-component model. A sample quantile uses an order statistic or interpolation between order statistics; interpolation conventions differ in software.\n\nThe population quantile remains a feature of the true distribution, not of the empirical algorithm.",
  "a011ab5d6bb5e21349587fd4db13cd2e8b9521e98373e5cdf0eb90ec4f91b478": "Often only a mean, variance or nonnegativity assumption is available. Probability inequalities turn such limited information into valid bounds.\n\nMarkov bounds nonnegative variables using expectations, Chebyshev bounds deviations using variance, and Jensen compares expectations before and after convex transformations. They are not exact tail calculations and their usefulness depends on how much information is available.\n\nA bound of 1 or larger is valid but uninformative; tighter distribution-specific methods may then be necessary.",
  "966d7dd4b3cddcf97d704c2eb432b58274e32b8225bf993b3e147d2a4cbaaa83": "Distribution-free bounds are useful when the model tail is uncertain. For safety or resource planning, state the inequality, information used and threshold.\n\nA loose upper bound should not be presented as an estimated event rate. For sampling theory, these inequalities give nonasymptotic statements valid at finite sample size.\n\nFor model checking, failure of a proposed probability to respect a valid bound indicates inconsistency; satisfying it does not prove the model is correct. In estimation, Jensen warns of transformation bias, such as averaging an exponential transform of a noisy quantity.",
  "c39fa477637c2b340a865a9d3fec5c814c6215df894988d3962909c2b84038c9": "A sequence of random variables can approach a limit in several mathematically distinct senses. Averages may concentrate, random functions may converge for almost every outcome, or distributions may approach a normal shape.\n\nThe choice determines which subsequent conclusions are justified. Almost-sure and in-probability convergence compare variables on a common probability space.\n\nConvergence in distribution compares their probability laws and does not require such a coupling. We examine implications and explicit counterexamples.",
  "b51564f1db4fa87d6dcfc688c14eb8fcafe31e9d5d06d6113b4f9414271d6225": "For random variables $X_n,X$ on a common space, almost-sure convergence means $P(\\{\\omega:X_n(\\omega)\\to X(\\omega)\\})=1$. Convergence in probability means for every $\\varepsilon>0$, $P(|X_n-X|>\\varepsilon)\\to0$.\n\nMean-square convergence means $E|X_n-X|^2\\to0$ (with finite expectations eventually). Convergence in distribution means $F_{X_n}(x)\\to F_X(x)$ at every continuity point of $F_X$.\n\nThe continuity restriction is essential: $X_n=1/n$ converges to zero, but $F_{X_n}(0)=0$ whereas $F_X(0)=1$. In distribution is also characterised by convergence of expectations of all bounded continuous test functions.\n\nThis latter theorem is a useful bridge to probability measures; it does not imply convergence of expectations of unbounded functions such as $x$ or $x^2$.",
  "a25d60ad1d82ae8c9d2b43c089930e27bc8fa4d7272a7712b5c95bba18534ae3": "**Example 1.** On $U\\sim U(0,1)$, set $X_n=n1_{\\{U\\le1/n\\}}$. Almost every $U>0$ eventually lies outside the event, so $X_n\\to0$ almost surely and in probability.\n\nBut $EX_n=1$ and $EX_n^2=n$, so neither mean convergence nor mean-square convergence follows. Rare large values dominate moments.\n\n**Example 2.** Let independent Bernoulli variables $X_n$ have success probability $1/n$ for $n\\ge2$. $P(X_n>.5)=1/n\\to0$ and $EX_n^2=1/n\\to0$. Yet the independent second Borel–Cantelli lemma with divergent harmonic sum yields infinitely many successes almost surely, so no almost-sure convergence to zero. Mean-square convergence need not imply almost-sure convergence.\n\n**Example 3.** Let $X$ be equally likely $-1,1$ and set $X_n=-X$ for every $n$. All $X_n$ have the same law as $X$, hence converge to it in distribution. But $|X_n-X|=2$ always; no convergence in probability on this coupling. Equality of laws is not pathwise equality.\n\n**Example 4.** For $X_n=Z/n$ with $EZ^2<\\infty$, convergence is almost sure (finite $Z$), mean square ($EZ^2/n^2\\to0$), in probability and distribution. Here all four follow from strong information about the coupling.",
  "ca7c4c2dc3ec8aa5ba2fbbba9efa0954f41ff3516dce77f2ea6b6a89ca803114": "If $X_n\\to X$ almost surely and $g$ is continuous at $X$ almost surely, then $g(X_n)\\to g(X)$ almost surely by ordinary continuity along paths. Analogous continuous mapping theorems hold for convergence in probability and distribution.\n\nSlutsky's theorem: if $X_n\\Rightarrow X$ and $Y_n\\to c$ in probability, then $X_n+Y_n\\Rightarrow X+c$, $X_nY_n\\Rightarrow cX$ and $X_n/Y_n\\Rightarrow X/c$ for nonzero $c$ with ratio well defined asymptotically. Independence is not required.\n\nThis supports replacing an unknown population SD with a consistent estimated SD in large-sample standardisation. Two arbitrary marginal distributional limits alone do not justify summing their limits independently; joint convergence or another sufficient condition is needed.",
  "882e4d80765788228d2bdfa757d3ef15c96091f79f82bf5421ba176ee569a61f": "A simulation estimator can converge in probability under repeated independent sampling while a particular finite run still differs from the target. Strong laws concern almost all infinite sequences; they do not guarantee monotonic improvement at each step.\n\nWeak convergence can justify approximate quantiles at continuity points but not automatically expectation or tail moments. For heavy-tailed models, examine integrability and uniform integrability when exchanging limits and expectations.\n\nThis is especially relevant to nonlinear transformations of estimates and risk metrics.",
  "905db96b8dfc26d4ff5a1778971c36d9defaea074b1b2a1228a681af0272f3ed": "The law of large numbers links a population expectation to long-run empirical averages. It does not say every sequence of observations improves monotonically, nor that finite samples exactly reproduce their expected values.\n\nTwo main versions differ in convergence mode. We prove the finite-variance weak law, state the stronger iid integrable laws accurately and examine what fails with dependence or infinite moments.",
  "c42f83ac1271ba6a85c71db94aa427ccd62facb7106fdec63b6cff178c841c6a": "For iid variables with $E|X_1|<\\infty$, the weak law holds without finite variance. A proof sketch with truncation: choose $M$ large and define $Y_i=X_i1_{\\{|X_i|\\le M\\}}$.\n\nThe bounded iid $Y_i$ satisfy the finite-variance weak law toward $EY_1$. The mean difference $|EX_1-EY_1|\\le E[|X_1|1_{\\{|X_1|>M\\}}]$ is arbitrarily small for large $M$ by integrability.\n\nThe probability that the average absolute omitted terms exceeds a tolerance is bounded via Markov by the same tail expectation divided by that tolerance. First choose $M$ controlling the tail, then take $n$ large for the truncated average. This proves convergence in probability.\n\nThe iid strong law states that if $E|X_1|<\\infty$, $\\bar X_n\\to\\mu$ almost surely. Its general proof requires additional tools (truncation and maximal inequalities) beyond the weak-law calculation.\n\nOne restricted strong-law proof for centred iid variables with finite fourth moment uses $E(S_n^4)=nE(X^4)+3n(n-1)\\sigma^4$, obtained by expanding and retaining only terms with no singleton index. Thus $E[(S_n/n)^4]=O(n^{-2})$ and Markov plus Borel–Cantelli gives almost-sure convergence for every rational positive tolerance.\n\nThis demonstrates why the summability requirement differs from the Chebyshev $O(1/n)$ bound; the latter alone does not prove the strong law by Borel–Cantelli.",
  "05e0f9c4aa121f5665ffbe4bd2cba234ca09800104abb0054755c18d53640e09": "**Example 1.** For iid Bernoulli($p$), $\\bar X_n$ is sample proportion with mean $p$ and variance $p(1-p)/n$. With unknown $p$, the upper bound $p(1-p)\\le1/4$ gives $P(|\\hat p-p|\\ge.05)\\le100/n$.\n\nTo make this at most .05 using Chebyshev alone requires $n\\ge2000$. The bound is conservative, not a normal-theory sample-size formula.\n\n**Example 2.** Iid variables with mean 12 variance 25: for $n=100$, deviation of mean at least 1 is bounded by .25. For $n=1000$, bound .025. Actual probabilities depend on distribution, but the guarantee uses only moments and uncorrelatedness.\n\n**Example 3.** If all observations equal one common nondegenerate variable $Z$, then $\\bar X_n=Z$ for every $n$. The variance does not shrink. Increasing the number of duplicated observations adds no independent information. This is the extreme case of clustering.\n\n**Example 4.** If iid standard Cauchy observations are averaged, their average remains standard Cauchy by the characteristic-function product. It cannot concentrate around a finite mean. The integrability assumption is not technical decoration.",
  "a691959fe556f52427f0a33821b256aa0697e855f7b245eff01257572652805f": "For any measurable set $A$, the average of iid indicators $1_{\\{X_i\\in A\\}}$ converges almost surely to $P(X\\in A)$ by the strong law. At fixed $x$, the empirical CDF $F_n(x)$ is such an average; uniform convergence over all $x$ is a stronger theorem (Glivenko–Cantelli), not proved solely by pointwise convergence.\n\nFor simulation, the LLN justifies approximating $E[g(X)]$ by average of $g(X_i)$ when the expectation is absolutely integrable. Reliable modelling still requires correct data generation, seeds for reproducibility and quantified Monte Carlo error. A precisely simulated wrong model remains wrong.",
  "453f70ab833e78e2a98f68e91d63c745899524f69187b1019d34d548b18b7ca6": "The central limit theorem (CLT) describes the distribution of centred and scaled sums, while the LLN describes concentration of averages. A frequent mistake is to say that the observations themselves become normal as their sample size increases.\n\nTheir individual distribution remains unchanged. The CLT describes a newly constructed statistic. We establish the iid finite-variance theorem and discuss practical approximation, quantitative error and cases where the theorem cannot be invoked.",
  "d54aad6aba03e3bcabc5caddaad5a5fa3301a9a093cdba4d5b8415205d775188": "**Example 1.** For iid nonnormal measurements with mean 40, SD 12, $n=36$, the sample mean has mean 40, SD 2. CLT approximation $P(\\bar X>44)\\approx1-\\Phi(2)=.02275$.\n\nExact equality requires additional assumptions. If data are highly skewed, this sample size may not provide a good tail approximation.\n\n**Example 2.** For $X\\sim\\mathrm{Bin}(100,.4)$, mean 40 and variance 24. Approximate $P(X\\le45)$ using continuity correction $\\Phi((45.5-40)/\\sqrt{24})$, approximately .869.\n\nThe correction aligns a continuous interval with integer masses. Compare to an exact binomial CDF rather than reporting an approximation as exact.\n\n**Example 3.** If $X_i$ are iid exponential(rate 2), mean .5 and variance .25. Sum of 20 is exactly gamma(shape 20,rate 2); CLT approximates sum by $N(10,5)$. The exact gamma tail gives a benchmark for the approximation and illustrates how shape improves with growing $n$.\n\n**Example 4.** Iid Bernoulli(.001) count with $n=100$ has expected successes .1. A normal approximation is poor despite $n=100$, since most observations yield zero count and support is strongly discrete.\n\nA Poisson approximation or exact binomial calculation is more appropriate. Rules based on $np$ and $n(1-p)$ are heuristics, not universal theorem thresholds.",
  "d50bd38aa547c7e4c2133b8ced23aa2b8bec1b6b60bc4c27b1d3b2facbcced9e": "If $E|X-\\mu|^3<\\infty$, a Berry–Esseen theorem bounds the maximum CDF difference between $Z_n$ and $\\Phi$ by $C E|X-\\mu|^3/(\\sigma^3\\sqrt n)$ for a universal constant $C$. This illustrates how skewness and tail size affect speed, although the bound can be conservative.\n\nGeneral independent non-identical CLTs require conditions preventing one observation from dominating total variance, such as a Lindeberg condition. Dependent-data CLTs require other hypotheses and often a long-run variance instead of $\\sigma^2$.\n\nInfinite variance can lead to different limiting distributions or rates; a standard Cauchy sum is a counterexample to the usual finite-variance conclusion. A valid theorem and an accurate approximation for a specific finite sample are distinct issues.",
  "bc14dc148e9f7e969a0246ce8a31cab1ab517f659696b31b5df10c9437714164": "A statistic is a measurable function of a sample that does not depend on unknown parameters for its calculation. Its sampling distribution describes repeated-sample variability under an assumed population and design.\n\nThe observed value of a statistic is one realisation, not its sampling distribution. This distinction underpins standard errors, confidence intervals, tests and estimator comparisons developed in the following Statistical Inference course.",
  "aeb2c429fd0ca1f746bce0d4b332a6203f96405bfd1c02b144d0e4c548d972c4": "**Example 1.** For 16 iid $N(20,8^2)$ observations, mean SD is 2. Probability $\\bar X>24$ equals $1-\\Phi(2)$. The sample variance has distribution $(64/15)\\chi^2_{15}$ with mean 64.\n\n**Example 2.** For 25 normal observations of unknown mean and variance, the statistic $(\\bar X-\\mu)/(S/5)$ has $t_{24}$ distribution. A central probability statement with probability .95 is $P(-t_{.975,24}\\le T\\le t_{.975,24})=.95$.\n\nRearranging yields an interval random before sampling; its repeated-sample coverage is .95 under the model. Interpretation after observation is developed in inference, not a claim of posterior probability.\n\n**Example 3.** Two independent normal samples with sizes $n_1=10,n_2=15$ and known variances 4,9. Mean difference is normal with mean $\\mu_1-\\mu_2$ and variance $4/10+9/15=1$.\n\nIf observations are paired instead, the covariance term must be included; the same formula is not justified.\n\n**Example 4.** For $n=50,p=.2$, sample proportion has mean .2 and SD $\\sqrt{.16/50}\\approx.05657$. Probability proportion at least .3 is exact binomial tail $P(K\\ge15)$. A normal approximation uses $(14.5-10)/\\sqrt8$ as the continuity-adjusted threshold for the count.",
  "58c1598ef49a22251ec14bf28558270b3007565333af3e64f91f5c11fed6b65b": "Independence and identically distributed observations are properties of a design/model, not automatic features of rows in a spreadsheet. Repeated measurements, clusters, time series or survey weights can change the sampling variance.\n\nThe standard error is the SD of a statistic under repeated sampling, distinct from sample SD describing observations. A sample SD divided by $\\sqrt n$ estimates the standard error for iid mean; if dependence is present, use a justified alternative.\n\nThe bootstrap estimates a sampling distribution by resampling from an empirical model but its validity depends on the sampling structure and statistic. Do not resample individual rows when the independent unit is a cluster without accounting for that design.",
  "a591355dca3a2063a1d7b88929f66008e4597bec19b862860f828dd2b57b12ed": "Monte Carlo estimates an integral, probability or expectation using random samples from a specified model. It is a numerical method, not a substitute for a scientifically justified model.\n\nA credible simulation identifies the target estimand, random mechanism, generator, seed strategy, sample size and uncertainty. It validates against exact results where available and distinguishes numerical Monte Carlo error from uncertainty about model inputs.",
  "5794f8cd06387ba80cf40f3de504051cf489bb793200a8c9210a4ef9c52d8bf7": "For iid draws $X_1,\\ldots,X_N$ from $f$, estimate $\\theta=E_f[g(X)]$ by $\\hat\\theta=N^{-1}\\sum g(X_i)$. If $E|g(X)|<\\infty$, the LLN gives consistency.\n\nWith finite variance $\\tau^2=\\operatorname{Var}(g(X))$, estimate is unbiased and has variance $\\tau^2/N$. Its Monte Carlo standard error (MCSE) is estimated by $s_g/\\sqrt N$; an approximate CLT interval is $\\hat\\theta\\pm z_{.975}s_g/\\sqrt N$ when assumptions and sample size permit.\n\nThis interval describes simulation error conditional on the model and its parameters, not a confidence interval for an unknown clinical parameter inferred from observed data. For event probability $p$, take $g=1_A$, giving exact variance $p(1-p)/N$ and estimated MCSE $\\sqrt{\\hat p(1-\\hat p)/N}$.\n\nIf a rare event is never observed, this plug-in MCSE is misleadingly zero; exact binomial bounds or better simulation designs are required. For zero successes in $N$ iid runs, the one-sided 95% upper bound solves $(1-p)^N=.05$, giving $1-.05^{1/N}\\approx3/N$.",
  "9f5319db7b1ac1e23f9a7508d8d4972c8388bbb87dbfcdc0f951650fc8f10ea1": "Antithetic sampling uses pairs $U,1-U$ for a uniform generator. Define pair average $A=[g(U)+g(1-U)]/2$, unbiased for the same target if both terms have same expectation.\n\nIts variance is $\\tfrac12\\tau^2+\\tfrac12\\operatorname{Cov}(g(U),g(1-U))$. With independent pairs and negative covariance, variance is lower than using the same total number of independent evaluations.\n\nFor monotone $g$, the covariance is nonpositive; this follows by considering independent $U,V$ and $2\\operatorname{Cov}(a(U),b(U))=E[(a(U)-a(V))(b(U)-b(V))]$ for opposite monotonicity.\n\nA control variate uses $H$ with known expectation $m_H$ and estimator mean of $G-c(H-m_H)$. It remains unbiased for fixed $c$ with finite moments.\n\nVariance of one adjusted draw is $\\operatorname{Var}(G)+c^2\\operatorname{Var}(H)-2c\\operatorname{Cov}(G,H)$, minimised at $c^*=\\operatorname{Cov}(G,H)/\\operatorname{Var}(H)$ when variance positive. Estimating $c$ on the same data may introduce finite-sample complications; use a pilot run or justified procedure.\n\nImportance sampling for density $f$ and proposal $q$ uses $E_q[g(X)f(X)/q(X)]$. Require $q>0$ wherever $g f$ contributes nonzero mass; for signed integrands require absolute integrability and for standard errors finite second moment under $q$.\n\nThe identity follows by cancellation in the integral. A badly chosen proposal can increase variance dramatically. Rare-event applications target regions where $g$ is nonzero, but weight stability must be checked.",
  "1a0a775fec024ec1f15c27dba262d6780e10f3f7752b8a7a3447b4f94cf5a9bb": "**Example 1.** A simulation of 10,000 iid trials observes 1,800 successes. Estimate .18, MCSE $\\sqrt{.18(.82)/10000}\\approx.00384$, approximate interval $.18\\pm.00753$. This quantifies numerical uncertainty, assuming correct simulation design.\n\n**Example 2.** To guarantee MCSE at most .005 for an indicator regardless of $p$, use $p(1-p)\\le.25$ and require $N\\ge10000$. Halving MCSE requires quadrupling $N$ under iid sampling.\n\n**Example 3.** Estimate $E(U^2)=1/3$ using $U\\sim U(0,1)$. Plain variance per evaluation is $1/5-1/9=4/45$. Pair antithetic average $A=U^2-U+1/2$ has mean $1/3$ and variance $1/180$ (integrate $A^2$ to get $7/60$).\n\nFor $M$ independent pairs variance $1/(180M)$, versus $4/(45\\cdot2M)=2/(45M)$ for $2M$ independent evaluations: an eightfold reduction.\n\n**Example 4.** For $G=U^2$ and $H=U$, $EH=.5$, $\\operatorname{Cov}(G,H)=1/4-1/6=1/12=\\operatorname{Var}(H)$. Thus $c^*=1$. Adjusted $U^2-U+.5$ has variance $1/180$. Both examples show why a mathematical variance calculation should accompany computational efficiency claims.",
  "715eaa56600ae8304c8a7cfa8a53c45a43f2d293f4afc8b05dcfe638412ad7e4": "Record generator and library versions, seed, all parameters, number of replicates and code. Set a seed once before a simulation stream, not the same seed inside every repetition.\n\nFor separate simulation scenarios, deliberately use independent streams or common random numbers if the comparison is designed to exploit correlation. Avoid treating dependent draws as iid: MCMC output may require effective sample sizes or autocorrelation-adjusted standard errors.\n\nCheck numerical bias, overflow and underflow. Validate deterministic formulas against exact calculations and stochastic summaries against their expected error scales.\n\nReport sensitivity to plausible input assumptions separately from Monte Carlo variation.",
  "d1a1d0644085f9d92a43790d3ef526315515fd2396a4148f5d5b579567cbd27b": "This capstone integrates conditional probability, joint laws, mixtures, moments, convergence and Monte Carlo. Consider a hypothetical screening programme for a condition.\n\nAll numerical inputs below are synthetic, not clinical estimates or medical recommendations. The scientific question is how prevalence and test characteristics jointly determine positive-test burden and uncertainty.\n\nA model is built, solved analytically, implemented computationally and subjected to sensitivity checks. The aim is to demonstrate transparent reasoning, not to optimise a real clinical decision.",
  "5ea7f32afb361fc9db889b4223cd69723895fb84026af7ed580c397ba34c9e17": "Let latent subgroup $G\\in\\{0,1\\}$ with $P(G=1)=w=.3$. Conditional disease indicator $D|G=g\\sim\\mathrm{Bernoulli}(p_g)$ with $p_0=.02,p_1=.10$.\n\nTest indicator $T|D,G$ has sensitivity $s=.90=P(T=1|D=1,G=g)$ and false-positive probability $f=.05=P(T=1|D=0,G=g)$, assumed the same across groups. Across independently sampled individuals, draw $G$, then $D$, then $T$.\n\nThe joint PMF factorises as $P(G=g)P(D=d|G=g)P(T=t|D=d,G=g)$. The final conditional independence of $T$ from $G$ given $D$ is an explicit simplifying assumption.\n\nIt need not hold for real tests with spectrum effects. The estimands are population prevalence $\\pi=P(D=1)$, positive-test probability $q=P(T=1)$, positive predictive value $v=P(D=1|T=1)$, expected true and false positives among $n$ individuals, and the distribution of a future count of positives.\n\nDefine every quantity before computing it; predictive value and sensitivity are not interchangeable.",
  "22530f679f60c41d6c3df41d5aaf640ff44443e96e3546d96059e3466cd3c2f4": "**Example 1: subgroup prediction.** For $G=0$, $q_0=.9(.02)+.05(.98)=.067$ and PPV $.018/.067\\approx.2687$. For $G=1$, $q_1=.09+.045=.135$ and PPV $2/3$.\n\nThe marginal PPV is not $.7$ times first plus $.3$ times second: among positive-test individuals, subgroup weights are $P(G=g|T=1)=P(G=g)q_g/q$. Weight by these to recover $.4531$. Conditioning changes subgroup weights.\n\n**Example 2: change test specificity.** If false-positive rate falls to .01 while sensitivity stays .90, $q=.0396+.00956=.04916$ and PPV $.0396/.04916\\approx.8055$. The predicted positive burden decreases.\n\nThis hypothetical calculation does not imply a real test can improve specificity without changing sensitivity; evaluate realistic joint parameter changes.\n\n**Example 3: prevalence sensitivity.** With fixed $s,f>0$, write $v(\\pi)=s\\pi/[f+(s-f)\\pi]$. Differentiate to get $v'(\\pi)=sf/[f+(s-f)\\pi]^2>0$.\n\nEven identical test performance yields different predictive values in populations with different prevalence. At $\\pi=0$ PPV zero when $f>0$; at $\\pi=1$ PPV one when $s>0$. A plot of this curve is an interpretable sensitivity analysis.\n\n**Example 4: clustered sampling.** Suppose each cohort shares one random prevalence $P$, with mean .044 and variance .0004, and individuals are conditionally independent given $P$. Their conditional positive risk is $Q=f+(s-f)P$.\n\nMarginal mean $EQ=.0874$, variance of $Q$ is $.85^2(.0004)=.000289$. For a cohort of 1000, total variance of positive count becomes $1000q(1-q)+1000(999)\\operatorname{Var}(Q)=79.76124+288.711=368.47224$.\n\nThe marginal risk is unchanged but uncertainty is much larger. This is a different sampling model, not a correction to the independent-person calculation.",
  "890ed74851d98ff73538383989bb27ee8335aa9f935685970ec598c7fb886d74": "This toy study assumes fixed known test characteristics, independent sampling at the individual level in the primary scenario, correct subgroup probabilities and accurate disease labels. Real estimates of prevalence, sensitivity and specificity carry sampling uncertainty and may vary with setting, disease spectrum and measurement protocol.\n\nAn imperfect reference standard, verification bias or selected sampling can invalidate inputs. The synthetic model demonstrates how to compute predictive values given assumptions; it cannot establish clinical utility, benefits, harms or causal effects.\n\nA complete research report should distinguish analytic predictions, simulated verification, sensitivity analysis and external evidence. It should also state the estimand and population precisely, including whether uncertainty is over independently sampled people, cohorts or estimated parameters."
};
export function formatProbabilitySection(body:string):string {
  return formattedBodies[createHash("sha256").update(body,"utf8").digest("hex")] ?? body;
}
