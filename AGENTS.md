# GLM Oracle — research instructions

Use LeanWiki as shared, domain-independent research infrastructure. Do not duplicate its acquisition, digestion or verification tools. Pin compatible Lean/Mathlib and LeanWiki revisions once available. Promote general reusable results upstream; keep project-specific theorems and manuscript here.

## Primary scientific objective

Read research/QUESTION.md as the authoritative research specification. Determine whether coefficient-specific LASSO regularization in GLMs, with latent individual penalty rates and shared unknown prior hyperparameters estimated from the data, satisfies oracle properties without cross-validation or externally prescribed sample-size-dependent hyperparameter sequences. Characterize conditions on the prior family, the hyperparameter learning procedure, the design, and initialization. Do not presume the conjecture is true.

Distinguish a fixed prior family with learned hyperparameters from a prior with fixed numerical hyperparameters and from a prescribed sequence of priors. The asymptotic behavior of the learned hyperparameters and resulting weights is a central proof obligation, not an assumption that resolves the research problem. Externally specified oracle rates may be used as benchmarks and conditional lemmas only.

Specify the actual model, likelihood normalization, dispersion, prior parameterization, objective, initialization and EM/ECM updates. Distinguish joint marginal MAP, empirical Bayes marginal likelihood integrating out coefficients, and hierarchical estimation with hyperpriors. Establish existence and well-posedness of the estimator, investigate boundary degeneracy and identifiability, and account for the finite number of coefficient-level observations at fixed p. Do not silently introduce tuning sequences or claim that estimating hyperparameters automatically ensures oracle properties.

## Distribution-agnostic inverse research

The primary deliverable is a construction or characterization of a proper prior family and a well-posed hyperparameter learning rule whose induced penalty meets the regularity and asymptotic conditions for oracle properties under explicit design assumptions. Do not prescribe any named family, including Gamma, as the default or mandatory first step. Derive admissibility criteria from the oracle theorem, use Laplace representations and complete monotonicity where appropriate, and prove that estimated hyperparameters achieve the required rates. Include nonexistence results if justified. Named families are optional benchmarks and counterexamples. Separate assumptions on the design/likelihood from conditions the prior can actually satisfy.

## Research workflow

Begin with scalar and orthogonal Gaussian regression. Prove soft-thresholding and weighted LASSO results, then characterize prior-induced weights using Laplace transforms. Investigate the inverse prior construction and compare admissible learning procedures; derive or disprove their asymptotic weight rates. The Gamma mixer and its joint-objective degeneracy may serve as optional examples, without priority over other constructions. Investigate impossibility results and counterexamples. Review Adaptive LASSO, generalized double Pareto, Bayesian Hyper-Lassos, Bayesian Adaptive Lasso and related literature before claiming novelty. Extend to nonorthogonal fixed-p designs and GLMs only with justified regularity conditions. Explicitly state additional assumptions for high-dimensional extensions.

Distinguish deterministic and data-dependent weights, one-step weighted LASSO, finite EM iterations, global/local optima and EM limit points. Keep selection consistency, efficient asymptotic normality, oracle inequalities, exact oracle recovery and algorithmic convergence separate.

When LeanWiki gains a relevant verified result, consume it in this repository and resume the original proof obligation. If a dependency is missing, resolve it recursively through LeanWiki, Mathlib and existing literature, then return to the project. Produce actual Lean declarations and proof attempts rather than only updating Markdown. Maintain the research frontier and manuscript.

Use verified Lean results wherever possible; compile and audit transitive axioms and semantic equivalence. No sorry/admit/unjustified axioms in verified results. Track unresolved lemmas and unsuccessful strategies. Separate theoretical proof, empirical evidence and algorithmic convergence. Maintain a LaTeX manuscript with verified citations and explicit status. Protect local source documents and credentials. Do not publish unpublished findings beyond the already-authorized public repository without considering the researcher's preferences.

## Mandatory Research Delivery Protocol

No mathematical advance in this repository is fully delivered until it has passed through all of the following stages. This protocol is permanent and mandatory. It does not replace the scientific objectives above; it governs how glm-oracle results are registered, published, compiled, and audited through GitHub while LeanWiki remains the independent shared library.

Stages for every coherent mathematical work unit:

1. Mathematical statement and semantic review.
2. Lean formalization.
3. Local verification.
4. GitHub issue.
5. Dedicated Git branch.
6. Commit and push.
7. Pull request.
8. Remote CI verification.
9. Investigation of CI results.
10. Final research status update.

A coherent work unit is a theorem, a dependent lemma cluster, a bibliographic formalization, a verified counterexample, or a reusable project improvement. Do not open an issue for every tactic attempt, syntax fix, or isolated trivial lemma. Project-specific results stay here; reusable mathematics is promoted to LeanWiki under LeanWiki's own delivery protocol.

### Research isolation

Do not develop delivery work directly on `main`. Use a Git worktree, a research branch, or another isolated workspace. If formalization begins before an issue exists, keep the work isolated; after local verification, create the delivery branch associated with the issue. Do not lose or overwrite prior work. Do not force-push `main`. Do not use `git reset --hard` or `git clean` to resolve compilation problems without explicit authorization. Do not mix unrelated changes into the mathematical obligation being delivered. Preserve independent Git history from LeanWiki; never make LeanWiki depend on this repository.

### Local verification gate

Before publishing a result as verified:

- Run `lake build` on new modules.
- Run a full `lake build` when resources permit.
- Run the repository verification script (`scripts/verify-lean.sh` when present), with LeanWiki at the pinned revision in `ci/lean-wiki-revision`.
- Confirm imports from root modules (`GlmOracle.lean`).
- Run `#print axioms` on new declarations.
- Audit transitive axioms.
- Review semantic correspondence between the mathematical proposition and its Lean representation.

Allowed standard axioms only:

```text
propext
Classical.choice
Quot.sound
```

Reject results that depend on `sorry`, `admit`, `sorryAx`, unjustified custom axioms, circular hypotheses, or definitions that artificially trivialize the original goal. Compilation is not semantic correctness. A Markdown/LaTeX/LLM proof alone is not a formalized result. Do not declare marginal learning, NPMLE, EB, or ECME resolved merely because a pipeline label exists. If local verification is blocked by RAM, disk, or infrastructure, record the exact blocker and open a draft PR for remote verification; do not mark the result verified without effective evidence.

### GitHub issue creation

After local verification of a coherent unit, create a GitHub issue. Search open issues first and reuse an exact match. Recommended titles:

```text
[THEOREM] Prove KL-induced activation cost identity
[LEMMA] Establish uniform normal-Laplace kernel bounds
[COUNTEREXAMPLE] Refute global contraction under oracle scaling
[INFRA] Repair Lean verification workflow
[RESEARCH] Establish authentic marginal learning rates
```

Each issue must contain:

#### Mathematical objective
Precise mathematical statement.

#### Assumptions
Hypotheses and domain of validity.

#### Scientific motivation
Which research problem / frontier obligation the result unblocks.

#### Dependencies
Mathlib, LeanWiki (exact SHA when pinned), literature, and related issues.

#### Acceptance criteria
Concrete Lean declarations; compilable proof; axiom audit; no `sorry`/`admit`; semantic correspondence; updated `FRONTIER`/`WORKLOG`/`SESSION_REPORT` as appropriate; successful remote CI.

#### Verification evidence
Commands run, exit codes, toolchain versions, LeanWiki pin, and outcomes.

#### Remaining limitations
Extra hypotheses, unfinished obligations, and generalization risks.

Use existing labels when relevant (`research`, `formalization`, `axiom-audit`, `ci`, …). Create those labels when authorized and missing. Do not close an issue merely because a commit exists.

### Dedicated branch

Every issue has an associated delivery branch:

```text
research/<issue-number>-<short-description>
proof/<issue-number>-<short-description>
infra/<issue-number>-<short-description>
```

Examples: `proof/42-kl-activation-identity`, `research/43-authentic-marginal-rates`, `infra/44-lean-ci-repair`. Create the branch from a compatible, up-to-date revision. Keep the chain issue → branch → commits → PR. Prefer small coherent commits whose messages name the mathematical result obtained.

### Pull request creation

After local verification and pushing the delivery branch, open a pull request into `main`. Use `Closes #<n>` only when the PR fully satisfies the issue acceptance criteria; otherwise use a non-closing reference. The PR body must include:

#### Summary
Mathematical or technical result.

#### Formal statements
Precise statements and fully qualified Lean declaration names.

#### Mathematical verification
Hypotheses, proof strategy, and dependencies.

#### Local tests
Commands executed and actual outcomes.

#### Axiom audit
Detected axioms and evidence.

#### Semantic audit
Confirmation that the formalization matches the investigated proposition.

#### Dependency revisions
Lean, Mathlib, and LeanWiki SHA from `ci/lean-wiki-revision` (and matching checked-out revision).

#### Research status
One of: Complete proof; Partial proof; Verified counterexample; Analytical result pending formalization; Infrastructure repair; Blocked (with exact blocker).

### Remote CI verification and investigation

Remote CI must run on pull requests and on commits published to `main`. Investigate failing checks from the actual Actions logs. Prefer repairing the existing Lean verification workflow, `scripts/verify-lean.sh`, `ci/AuditAxioms.lean`, and `ci/lean-wiki-revision` over inventing parallel infrastructure. Update the LeanWiki pin when consuming new upstream verified results; keep Lean/Mathlib pins compatible. Do not merge until required checks pass, unless the failure is a documented infrastructure blocker being addressed by an `[INFRA]` issue/PR.

### Final research status update

Update `research/FRONTIER.md`, `research/WORKLOG.md`, and `research/SESSION_REPORT.md` with declaration names, commits, CI evidence, axiom-audit outcomes, and remaining obligations. Classify results as formally verified, analytical pending formalization, conjecture, refuted, or blocked (mathematical vs infrastructure). Keep the manuscript status aligned with verified progress.
