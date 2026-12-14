#import "theme.typ": *
#import "charts.typ": bar-chart

#show: deck.with(
  title: "Dodo Review: Does the code back the claim? | Little Differences",
  author: "Miklós Koren",
  brand: "miklos@littdiff.eu / littledifferences.eu",
)

// =============================================================================
// 01 · Cover
// =============================================================================
#cover(
  date: [December 14, 2026],
  venue: [BPLIM Workshop, Porto],
  kicker: [Dodo Review],
  tagline: [Software for human judgment],
  title: [Does the code \ back the claim?],
  subtitle: [Checking empirical claims against replication code],
  presenter: [Miklós Koren],
  affiliation: [Central European University & Little Differences],
)
#notes[BPLIM Workshop, Porto Business School, Monday December 14, 2026, 15:00-15:45 Lisbon time. Framing: here is our vision at Little Differences, and here is Dodo Review, a product that serves it.]

// =============================================================================
// 02 · Little Differences
// =============================================================================
#eyebrow[Little Differences]
= Software for human judgment

#cards(
  columns: 3,
  [
    == Comparative advantage
    Human judgment in research and teaching.
  ],
  [
    == Dodo Review
    Check research claims against code.
  ],
  [
    == First Rung
    Help students learn.
  ],
)

#takeaway[Human judgment is our comparative advantage. Build stuff that helps, not takes over.]
#notes[Sources: littledifferences.eu/blog/humanitys-last-novel (December 9, 2026) and littledifferences.eu/blog/its-the-little-differences (December 10, 2026).]

// =============================================================================
// 03 · The problem
// =============================================================================
#eyebrow[The problem]
= Reproducing a table is only the start

#compare(
  dark-right: true,
  [
    == Does it run?
    Tables and figures reproduce.
  ],
  [
    == Does it match the paper?
    Sample, variables, weights, standard errors.
  ],
)

#takeaway[Experience from 450+ REStud replication packages.]
#notes[Replication packages now ship with papers, but computational reproducibility only verifies that code runs.]

// =============================================================================
// 04 · The problem · Bridge
// =============================================================================
#eyebrow[The problem · Bridge]
= We trace claims back to code

#flow(
  [
    == Paper
    A testable claim
  ],
  [
    == Dodo Review
    Find the supporting computation
  ],
  [
    == Package
    Files and source lines
  ],
)

#takeaway[Claim → dependencies → evidence → verdict]
#notes[Bridge from the general problem to why human coding errors are hard to detect.]

// =============================================================================
// 05 · Human errors (choices)
// =============================================================================
#eyebrow[Human errors]
= Small coding choices change the analysis

#cards(
  columns: 2,
  [
    == Merge
    Dropped or duplicated rows
  ],
  [
    == Sample
    Restriction before constructing lags
  ],
  [
    == Variable
    Wrong deflator
  ],
  [
    == Weights
    Different normalization
  ],
)

#takeaway[Plausible code. Different analysis.]
#notes[Errors in empirical replication packages are rarely syntax errors or crashes. They are plausible-looking choices.]

// =============================================================================
// 06 · Human errors (languages)
// =============================================================================
#eyebrow[Human errors]
= Real packages mix languages

#split-visual(
  bar-chart(
    (
      (label: "Stata", value: 42, display: "42%"),
      (label: "MATLAB", value: 26, display: "26%"),
      (label: "Mixed", value: 13, display: "13%"),
      (label: "R", value: 8, display: "8%"),
      (label: "Python", value: 5, display: "5%"),
      (label: "Fortran", value: 3, display: "3%"),
      (label: "Julia", value: 2, display: "2%"),
      (label: "Dynare", value: 1, display: "1%"),
    ),
    max-val: 45,
  ),
  [
    == Beyond one language
    Shell scripts. Manual steps. Hard-coded values.
  ],
  [
    == Start from the claims
    Follow the claim across files.
  ],
)

#takeaway[100 sampled packages · 450+ in the ReStud archive]
#notes[Source: Verity package_sample.csv (42 Stata, 26 MATLAB, 13 mixed, 8 R, 5 Python, 3 Fortran, 2 Julia, 1 Dynare).]

// =============================================================================
// 08 · Judgment
// =============================================================================
#eyebrow[Judgment]
= Bugs are a social construct

#quote(attribution: [Goedecke (2026)])[Bugs depend on what people expect.]

== Relevance for scientific code
/ Code correctness: Code correctly implements the specification of the author.
/ Specification: Specification correctly captures the intent of the author.
/ Documentation: Author correctly describes specification in paper.
/ Context: Readers can interpret the paper claims correctly.

#takeaway[Goedecke (2026) seangoedecke.com/software-bugs-are-socially-constructed/]
#notes[Source: Sean Goedecke, seangoedecke.com/software-bugs-are-socially-constructed/.]

// =============================================================================
// 07 · Related work · Evidence across fields
// =============================================================================
#eyebrow[Related work · Evidence across fields]
= What does a successful check establish?

#table(
  columns: (22%, 43%, 35%),
  table.header([Field / approach], [Evidence], [Correspondence question]),
  [Mathematics · Lean \ #sub[Buzzard (2026)]],
  [\~38 of 290 developments omit the main theorem],
  [Formal statement ↔ paper claim],

  [Law · Lean \ #sub[Szoszkiewicz (2026)]],
  [173 projects; findings often concern the model of law],
  [Encoded rules ↔ legal meaning],

  [Software · Diffo \ #sub[He et al. (2026)]],
  [148 errors across 34 formal models],
  [Formal model ↔ original program],

  [Software bugs \ #sub[Goedecke (2026)]],
  [Bugs depend on users’ expectations],
  [Program behavior ↔ human intent],

  [Personal agents · PSIVal \ #sub[Meta Superintelligence Labs (2026)]],
  [27.6% best pass rate across 37 scenarios],
  [Task completion ↔ judgment and authority],
)

#takeaway[Dodo Review: computation ↔ empirical claim.]
#notes[Complementary examples across mathematics, law, software, and agents; not comparable performance benchmarks.]

// =============================================================================
// 09 · Review · Roadmap
// =============================================================================
#eyebrow[Review · Roadmap]
= Complementary checks in a replication review

#highlight-rows((5,))[
  #table(
    columns: (33%, 30%, 37%),
    table.header([Question], [Approach], [Example]),
    [Do the outputs reproduce?], [Execute the package], [Replicate+ (SAI Labs, n.d.)],
    [Can a reviewer find errors?], [Benchmark the reviewer], [CRED (Willner & Yanagizawa-Drott, 2026)],
    [Can the analysis be rebuilt?], [Reimplement from paper and raw data], [Kohler et al. (2026)],
    [Are data shared appropriately?], [Check sharing compliance], [DataSeer (n.d.)],
    [*Does this code implement this claim?*], [*Trace claim to evidence*], [*Dodo Review · Verity*],
  )
]

#takeaway[Our review: benchmark → examples → results → demo]
#notes[Verified from codedthinking/dodo-review issues #68, #61, #60, #58.]

// =============================================================================
// 10 · Review · Related work
// =============================================================================
#eyebrow[Review · Related work]
= Reproduce the analysis, or audit its implementation

#compare(
  dark-right: true,
  [
    == Reimplement the analysis
    Paper + raw data → new code
    #sub-note[Kohler et al. (2026)]
  ],
  [
    == Audit the implementation
    Known errors in reproducing packages
    #sub-note[Willner and Yanagizawa-Drott (2026)]
  ],
)

#takeaway[Verity: human-written code, unchanged claims, human-checked verdicts.]
#notes[Kohler et al. (2026) study agentic reproduction from paper and raw data; Willner & Yanagizawa-Drott (2026) benchmark error detection in reproducing agent-generated papers.]

// =============================================================================
// 12 · Verity benchmark (overview)
// =============================================================================
#eyebrow[Verity benchmark]
= Verity: real claims and real code

#stats(
  (value: "450+", label: "REStud packages"),
  (value: "1,659", label: "Claims extracted from 99 papers"),
  (value: "101", label: "Human-checked cases"),
  (value: "96", label: "Common evaluation cases"),
)

#verdict-strip(pass: 53, fail: 31, uncertain: 12)

#takeaway[Representative sample by claim type, programming language.]
#notes[450+ ReStud packages; 100 sampled; 1,659 extracted claims across 99 papers; common-96: 53 pass, 31 fail, 12 uncertain.]

// =============================================================================
// 13 · Verity benchmark (mutations)
// =============================================================================
#eyebrow[Verity benchmark]
= We change the code, keep the claim

#table(
  columns: (1fr, auto),
  table.header([Source of mismatch], align(right)[Count]),
  [Ordinary code drift], num[35],
  [Adversarial changes], num[12],
  [Published mismatch], num[7],
  [Planted verification note], num[2],
)

#takeaway[Machine-generated but human-plausible.]
#notes[Mirrors the real research failure mode: authors update code during revision and forget to update the text.]

// =============================================================================
// 14 · Verity benchmark (human vs agent)
// =============================================================================
#eyebrow[Verity benchmark]
= Human code is harder to check

#compare(
  dark-right: true,
  [
    == Agent-written code
    90–100% accuracy \
    APE slice; excluded from headline results
  ],
  [
    == Human-written code
    63–78% accuracy \
    Single models on common-96
  ],
)

#takeaway[Agent-generated papers: Willner and Yanagizawa-Drott (2026). Verity results: common-96.]
#notes[On v0.2.8 common-96, 15 single models range 62.5% (GPT-6 Astra) to 78.1% (Gemini 4 Argon).]

// =============================================================================
// 15 · Verity example 01 · Clear error
// =============================================================================
#eyebrow[Verity example 01 · Clear error]
= The code requires both thresholds

#quote["A river node is classified as a major tributary confluence if the flow increment exceeds 7.5% of the upstream flow rate *or* 10,000 cubic feet per second."]

#evidence-code(
  meta: [vt-94da3e1fb4 · replication_folder_share/code/merge_rivers.do · L94–101],
  verdict: "FAIL",
  highlight: 3,
  ```stata
  by ohio (pathlength), sort: replace trib = 1 if diff[_n-1] > 0.075 & diff[_n+1] != .
  replace leveltrib = 1 if leveldiff[_n-1] > 10000 & leveldiff[_n+1] != .
  replace trib = min(trib, leveltrib)
  ```,
)

#takeaway[max(trib, leveltrib) was replaced by min(trib, leveltrib)]
#notes[Verbatim evidence from Verity triplet vt-94da3e1fb4 (Stata, construction claim, gold fail).]

// =============================================================================
// 16 · Verity example 02 · Subtle drift
// =============================================================================
#eyebrow[Verity example 02 · Subtle drift]
= The code changes, but not enough

#quote["The doughnut robustness regression excludes all firms with full-time-equivalent size between *12 and 18*."]

#evidence-code(
  meta: [vt-34e3ce94c9 · Code/datafirm04.do · L227–238 → Code/tab2.do · L36],
  verdict: "PASS",
  highlight: 4,
  ```stata
  * Doughnut
  preserve
  drop tag
  gen tag=1 if (size>5 & size<=10) | (size>20 & size<=25)
  keep if tag==1
  save "${deriveddata}\dd_doughnut_collapse.dta", replace
  ```,
)

#takeaway[Pedantically true, but is this what readers expect?]
#notes[Verbatim evidence from Verity triplet vt-34e3ce94c9 (Stata, sample claim).]

// =============================================================================
// 16 · Verity example 02 · Subtle drift
// =============================================================================
#eyebrow[Verity example 03 · Uncertain]
= The pipeline is not complete

#quote["Foreign firms are dropped when computing the transition probabilities targeted in the calibration."]

#evidence-code(
  meta: [vt-29b6a26345 · fundamentals.do → mhCRRA.f90],
  verdict: "UNCERTAIN",
  highlight: 4,
  ```stata
  putexcel set compustat_moments.xls, replace
  putexcel A1 = matrix(moments), names
  ```
)

#evidence-code(
  meta: [vt-29b6a26345 · mhCRRA.f90],
  verdict: "UNCERTAIN",
  highlight: 4,
  ```fortran
  open(unit=5,file='prob_est.csv')
  ```
)

#takeaway[The two files may or may not be the same.]

// =============================================================================
// 11 · Dodo Review
// =============================================================================
#eyebrow[Dodo Review]
= Dodo Review is a _harness_ that reads the paper and code

#cards(
  columns: 3,
  [
    == Reasoning
    One-sentence reasoning for why the verdict is pass, fail, or uncertain.
  ],
  [
    == Evidence
    File and line citations for each claim.
  ],
  [
    == Uncertainty
    An explicit qualifying statement when evidence is missing.
  ],
)

#takeaway[Useful during research (also with AI) and before/after paper submission.]
#notes[Positioning line directly relevant to BPLIM / Banco de Portugal.]

// =============================================================================
// 21 · Demo
// =============================================================================
#eyebrow[Demo]
= One package, from claim to verdict

#demo-layout(
  [
    / 01 · Extract: Read the claim
    / 02 · Trace: Follow its dependencies
    / 03 · Verify: Inspect the verdict and evidence
    / 04 · Judge: Review the missing evidence
  ],
  url: [dodo.review],
  (
    verdict-card(
      meta: [Main Tables 2, 3, 7],
      verdict: "PASS",
      claim: ["Standard errors in firm employment regressions are clustered by region."],
      ref: [w4 Table_2 cost channel.do\#L22],
    ),
    verdict-card(
      meta: [River construction],
      verdict: "FAIL",
      claim: ["Major confluence if flow rises by 7.5% or 10,000 cfs."],
      ref: [merge_rivers.do\#L101 — min(trib, leveltrib)],
    ),
    verdict-card(
      meta: [Monetary deflation],
      verdict: "UNCERTAIN",
      claim: ["All monetary values are in 2015 constant euros."],
      ref: [Gap: upstream .dta inputs already deflated to 2015?],
    ),
  ),
)

#takeaway[Live demo · dodo.review]
#notes[Live preview URL: https://dodo-review-l3dsyrnhl-codedthinking.vercel.app (feat/verity-pipeline, commit 56307bc).]

// =============================================================================
// 19 · Results · Error Pareto
// =============================================================================
#eyebrow[Results · Error Pareto]
= Missed errors and false alarms

#image("figures/error-pareto-unweighted.svg", width: 100%)

#takeaway[Common-96 · unweighted · lower on both axes is better]
#notes[Common-96 unweighted (23 runs).]




// =============================================================================
// 18 · Results · Overall ranking (common-96)
// =============================================================================
#eyebrow[Results · Overall ranking (common-96)]
= Dodo Review has low, balanced error

#ranking-table(highlight: (1, 2, 3, 4))[
  #table(
    columns: (12%, 44%, 22%, 22%),
    table.header(
      align(right)[Rank],
      [System / Model],
      align(right)[Mean error (4 rates)],
      align(right)[Max error (4 rates)],
    ),
    num(bold: true)[1], [*Dodo Review A*], num(bold: true)[9.6%], num(bold: true)[13.3%],
    num(bold: true)[2], [*Dodo Review B*], num(bold: true)[10.1%], num[16.2%],
    num(bold: true)[3], [*Dodo Review C*], num(bold: true)[10.1%], num[16.4%],
    num(bold: true)[4], [*Dodo Review D*], num(bold: true)[10.6%], num(bold: true)[13.3%],
    num[5], [Gemini 4 Argon #sub[(best single)]], num[11.0%], num[16.0%],
    num[10], [Claude Fable 5.2], num[12.5%], num[14.9%],
    num[14], [Gemini 4 Neon], num[13.0%], num[21.9%],
    num[18], [Claude Opus 5.5], num[13.5%], num[17.2%],
    num[23], [GPT-6 Astra], num[18.7%], num[27.1%],
  )
]

#takeaway[Common-96 · mean and max of four rates: upward/downward × unweighted/design-weighted]
#notes[All 23 common-96 systems ranked by arithmetic mean of four error rates (unweighted/design-weighted × upward/downward).]

// =============================================================================
// 20 · Results · Limits
// =============================================================================
#eyebrow[Results · Limits]
= Some claims need evidence outside the package

#compare(
  [
    == False alarms
    Appendix specifications. \
    Unused scripts. Stale comments.
  ],
  [
    == Missing evidence
    Upstream data. Codebooks. \
    Calibration inputs.
  ],
)

#takeaway[12 of 96 cases cannot be settled from the package alone.]
#notes[12 of 96 common-96 cases (12.5%) have gold verdict uncertain.]

// =============================================================================
// 22 · Takeaways
// =============================================================================
#eyebrow[Takeaways]
= Check the claim against the code

#key-lines[
  - Real packages make this hard.
  - Dodo Review links verdicts to evidence.
  - The judgment stays with the researcher.
]

#takeaway(emphasis: true)[Software for human judgment.]
#notes[Close by returning to Little Differences' mission and inviting BPLIM researchers and data editors to test packages.]

// =============================================================================
// 23 · Closing
// =============================================================================
#closing(
  venue: [BPLIM Workshop · Porto],
  kicker: [Contact],
  title: [Thank you.],
  lede: [Bring a replication package.],
  contacts: (
    (label: [Speaker], value: [Miklós Koren \ CEU & Little Differences]),
    (label: [Email], value: [miklos\@littdiff.eu]),
    (label: [Web], value: [littledifferences.eu \ dodo.review]),
  ),
)

// =============================================================================
// Backup Slides (1–4)
// =============================================================================
#begin-backup

#eyebrow[Backup · Formal proof]
= Start with the statement

#highlight-first-term[
  / Statement: Does it match the text?
  / Compilation: Does it compile?
  / Proof: Does it prove that statement?
  / Kernel: Does it exploit a kernel bug?
]

#takeaway[Buzzard (2026) · Statement fidelity comes first.]
#notes[Buzzard (November 12, 2026) puts statement fidelity first because everything downstream is vacuous if the formal encoding misstates the claim.]

#eyebrow[Backup · Formal models]
= Formal models also need checking

#compare(
  [
    == Law
    173 projects across 59 states. \
    Model errors can look like legal errors.
  ],
  [
    == Software
    20/279 compare model and code. \
    148 errors across 34 models.
  ],
)

#takeaway[Szoszkiewicz (2026); He et al. (2026)]
#notes[Sources: Lukasz Szoszkiewicz (@lszoszk), December 12, 2026; He, Zhao & Chen, arXiv:2612.15219, December 9, 2026.]

#eyebrow[Backup · Benchmark design]
= Long tasks expose judgment errors

#cards(
  columns: 3,
  [
    == 37
    Simulated scenarios
  ],
  [
    == Weeks to months
    Task horizons
  ],
  [
    == 27.6%
    Strongest model pass rate
  ],
)

#takeaway[Meta Superintelligence Labs (2026)]
#notes[Source: Meta Superintelligence Labs, PSIVal, December 11, 2026.]

#eyebrow[Backup · Theory]
= Theory has the same correspondence question

#compare(
  [
    == Economicreasoning
    Assumptions → conclusions \
    Mathematica; qualitative assumptions
  ],
  [
    == Dodo Review
    Claims → computation \
    Empirical code
  ],
)

#takeaway[JMJ Economics (n.d.) · Economicreasoning]
#notes[Source: JMJ Economics, Economicreasoning, help.economicreasoning.com.]

// =============================================================================
// References (1–2)
// =============================================================================
#begin-references

#eyebrow[References · APA]
= References

#references-list[
  Blacklight. (2026, December 10). _Hundreds of papers report randomly generated numbers as data._ #link("https://blacklight.science/posts/papers-report-rng-data/")

  Buzzard, K. (2026, November 12). _“…and the proof is checked in Lean.”_ Xena. #link("https://xenaproject.wordpress.com/2026/11/12/and-the-proof-is-checked-in-lean/")

  DataSeer. (n.d.). _Home._ #link("https://dataseer.ai/")

  Goedecke, S. (2026, December 13). _Software bugs are socially constructed._ #link("https://www.seangoedecke.com/software-bugs-are-socially-constructed/")

  He, Y., Zhao, Y., & Chen, H. (2026). _Diffo: Differential auditing of formalizations of code_ [Preprint]. arXiv. #link("https://doi.org/10.48550/arXiv.2612.15219")

  JMJ Economics. (n.d.). _Economicreasoning._ #link("https://help.economicreasoning.com/")

  Kohler, B., Zollikofer, D., Einsiedler, J., Hoyle, A., & Ash, E. (2026). _Read the paper, write the code: Agentic reproduction of social-science results_ [Working paper]. #link("https://elliottash.com/wp-content/uploads/2026/04/Kohler-Zollikofer-Einsiedler-Hoyle-Ash-Read-Paper-Write-Code-Agentic-Reproduction-Social-Science-Results.pdf")
]

#takeaway[Sources cited in the main talk and backup slides.]

= References

#references-list[
  Koren, M. (2026a, December 9). _Humanity’s last novel._ Little Differences. #link("https://littledifferences.eu/blog/humanitys-last-novel")

  Koren, M. (2026b, December 10). _It’s the Little Differences._ Little Differences. #link("https://littledifferences.eu/blog/its-the-little-differences")

  Meta Superintelligence Labs. (2026, December 11). _PSIVal: Measuring personal superintelligence over long horizons._ Meta. #link("https://research.meta.ai/blog/psival")

  SAI Labs. (n.d.). _Verify and reproduce research._ #link("https://sai.science/review?mode=replicate")

  Szoszkiewicz, L. [\@lszoszk]. (2026, December 12). _1/13 Lean can prove that a claim follows from a formal model of the law. It cannot, by itself_ [Post]. X. #link("https://x.com/lszoszk/status/2131721850552230391")

  Willner, O., & Yanagizawa-Drott, D. (2026, September 25). _Verifying the verifiers: Towards autonomous policy evaluation._ University of Zurich. #link("https://ape.socialcatalystlab.org/verify")
]

#takeaway[Sources cited in the main talk and backup slides.]
