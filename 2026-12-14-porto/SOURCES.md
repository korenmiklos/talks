# Sources and Provenance — 2026-12-14 Porto (BPLIM Workshop)

## Branding & Lab Messaging
- Little Differences brand assets: `/Users/koren/Documents/business/codedthinking/products/little-differences/slides/brand/` (`wordmark-white-transparent.svg`, `avatar-blue-transparent.svg`)
- Little Differences palette & typography: `/Users/koren/Documents/business/codedthinking/products/little-differences/website/src/app/globals.css` (`#1e3bd1`, `#1a244a`, `#576382`, `#d9e3ff`, `#f0f2fc`, `#ccd4f0`; DM Sans, Zodiak, DM Mono)
- Blog posts:
  - Miklós Koren, *Humanity's Last Novel*, December 9, 2026 (`https://littledifferences.eu/blog/humanitys-last-novel`)
  - Miklós Koren, *It's the Little Differences*, December 10, 2026 (`https://littledifferences.eu/blog/its-the-little-differences`)

## Verity Benchmark & Results
- Benchmark documentation: `/Users/koren/Documents/business/codedthinking/products/dodo/verity-pydantic/verity/README.md`
  - Corpus: 450+ ReStud packages → 100 stratified packages sampled → 1,659 verified paper claims across 99 papers
  - Language draw (100 packages): Stata 42, MATLAB 26, Mixed 13, R 8, Python 5, Fortran 3, Julia 2, Dynare 1
  - Claim types (1,659 claims): Specification 32%, Construction 27%, Sample 26%, Inference 9%, Measurement 6%
  - Human checking of all 149 candidate triplets produced the 101-case benchmark; the reduction is not a held-out split.
  - Negative kinds: Organic drift 35, Adversarial 12, Real published 7, Injected note 2
- Release `v0.2.7` (`triplets-v1.0.0`, commit `0c744a278ae387e6dd94125c1098186e44010904`, 101 released cases):
  - `/Users/koren/Documents/business/codedthinking/products/dodo/verity-pydantic/results/releases/v0.2.7/manifest.json`
  - `/Users/koren/Documents/business/codedthinking/products/dodo/verity-pydantic/results/releases/v0.2.7/v0.2.7-cases.json`
  - All scoring tables and Pareto frontiers use the **common-96** subset (`n = 96`: 53 pass, 30 fail, 13 uncertain; constant-policy floor = 55.2%) across 23 runs.
  - Overall ranking table (slide 21) ranks all 23 systems by the simple arithmetic mean of 4 error rates (upward & downward, unweighted & design-weighted using `triplets.csv:weight`) and reports the max across those 4 rates.
  - Verbatim examples: `vt-94da3e1fb4` (river confluence, fail), `vt-34e3ce94c9` (doughnut sample, fail), `vt-6024620a9a` (region clustering, pass), `vt-9d0d0c046e` (2015 constant euros, uncertain).
  - Non-flagship models (`Model A`–`Model I`) and internal tools (`Dodo Review A`–`H`) are anonymized in the slides; cost metrics are excluded from all tables and figures.

## Competing Approaches (`codedthinking/dodo-review` issues)
The main review roadmap compares execution (Replicate+), verifier benchmarking (CRED), reimplementation (Kohler et al.), sharing compliance (DataSeer), and claim-to-code review (Dodo Review). A cross-field evidence table summarizes Buzzard on mathematics/Lean, Szoszkiewicz on law/Lean, Diffo on software formalizations, Goedecke on bugs and intent, and PSIVal on personal agents. A further overview distinguishes reimplementation from implementation auditing. The 27-slide main talk is followed by four backup slides and two compact slides of full APA references.
- Issue #68: SAI Labs Replicate+ (`https://sai.science/review?mode=replicate`)
- Issue #61: DataSeer (`https://dataseer.ai/`)
- Issue #60: Kohler, Zollikofer, Einsiedler, Hoyle & Ash, *Read the Paper, Write the Code* (`https://github.com/benjamin-kohler/social_science_replicability`)
- Issue #58: APE *Verifying the Verifiers* / CRED benchmark (`https://ape.socialcatalystlab.org/verify`)

## External References
- Blacklight, *Hundreds of papers report randomly generated numbers as data*, December 10, 2026 (`https://blacklight.science/posts/papers-report-rng-data/`). Publication date verified from the article; December 11 was the filing date.
- Kevin Buzzard, *...and the proof is checked in Lean*, Xena Project blog (Imperial College London), November 12, 2026 (summary: `https://assay.pub/works/and-the-proof-is-checked-in-lean/`)
- Lukasz Szoszkiewicz (`@lszoszk`), December 12, 2026 (`https://x.com/lszoszk/status/2131721850552230391`)
- He, Zhao & Chen, *Diffo: Differential Auditing of Formalizations of Code*, arXiv:2612.15219, December 9, 2026
- Sean Goedecke, *Software bugs are socially constructed* (`https://www.seangoedecke.com/software-bugs-are-socially-constructed/`)
- Meta Superintelligence Labs, *PSIVal: Measuring Personal Superintelligence Over Long Horizons*, December 11, 2026 (`https://research.meta.ai/blog/psival`)
- JMJ Economics, *Economicreasoning* (`https://help.economicreasoning.com`)
- Live demo preview: `https://dodo-review-l3dsyrnhl-codedthinking.vercel.app` (`feat/verity-pipeline`, commit `56307bc`, deployed December 9, 2026)
