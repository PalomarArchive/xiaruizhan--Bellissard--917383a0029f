# A Proof of Bellissard’s Dimension Conjecture

Xiarui Zhan (Peking University)

[Preprint, version 1](https://hexagonmath.org/abs/2612.05867v1) · [Original Lean release](https://github.com/xiaruizhan/physics/tree/5e7bfb1df4795791ee66060ce5175dc4bf132bd4/preprints/papers/A%20Proof%20of%20Bellissard%E2%80%99s%20Dimension%20Conjecture/build/anc) · [Registry metadata](formalization.yaml)

## What is proved

[AA_Statement.lean](AA_Statement.lean) proves `critical_almostMathieu_dimension`, Theorem 1.1 of the preprint. For the critical almost Mathieu operator on the complex Hilbert space $\ell^2(\mathbb Z)$,

$$
(H_{\alpha,\theta}u)_n = u_{n+1}+u_{n-1}+2\cos(2\pi(n\alpha+\theta))u_n,
$$

there is **one** $\kappa\in[0,1]$ such that, for Lebesgue-almost every $\alpha\in(0,1)$, the Hausdorff dimension of the full spectrum of $H_{\alpha,\theta}$ equals $\kappa$ for **every** real phase $\theta$. The exceptional set of frequencies does not depend on phase. Neither the dimension of a spectral measure nor a claim for every irrational frequency is intended.

Lean uses a nonnegative extended real bounded by one, so the constant is finite. The proof constructs a bounded complex-linear operator; its coordinates on every input determine it uniquely. No spectral or arithmetic hypotheses are imposed on the reader. [AA_Solution.lean](AA_Solution.lean) gives the named-operator formulation `CriticalAMO.bellissard_all_phases`. Section 10 of the paper maps the argument to the formal declarations.

## Relation to the question and earlier work

[Qu and Wang, Remark 1.2(i)](https://arxiv.org/abs/2611.33930v1) records the question about variation with **frequency**. Phase independence at a fixed irrational frequency does not answer it. Taking $\theta=0$ gives the frequency statement directly, and periodicity in frequency identifies the unit interval with a fundamental domain up to a null set. The almost-everywhere qualifier matters: Avila, Last, Shamis and Zhou exhibit exceptional irrational frequencies of dimension zero, whereas Qu and Wang give a positive almost-sure lower bound.

The additional bounds $0<\kappa\le 1/2$ in Corollary 1.2 use external results of Qu–Wang and Becker–Jitomirskaya–Krasovsky and are **not** formalized here. No numerical value of the constant is asserted. The monodromization method of Buslaev and Fedotov and the rational-frequency formula of Chambers provide background for the constructions in the paper. See [the source list](formalization.yaml) for references.

## Reproducing the checks

With Git and Elan installed, run from the repository root:

```sh
lake exe cache get
lake build AA_Statement
lake build Challenge
```

The toolchain selects Lean 4.37.1. The manifest pins Mathlib v4.37.1 at `58f6e1abecd1dd1ec62c854c5c1d0aa266502bcf`. A first build needs network access, disk space for Mathlib and time to compile the project.

The proof is the default target, `AA_Statement`. Its only axiom dependencies are `propext`, `Classical.choice` and `Quot.sound`. [Challenge.lean](Challenge.lean) independently states the same theorem using only Mathlib imports. Its single deliberate `sorry` is the statement placeholder for [Comparator](comparator.json); a warning when building that separate target is expected. No proof module imports the Challenge. The two modules declare the same theorem name and should not be imported together.

The 362 proof modules are unchanged from the [original release](https://github.com/xiaruizhan/physics/tree/5e7bfb1df4795791ee66060ce5175dc4bf132bd4/preprints/papers/A%20Proof%20of%20Bellissard%E2%80%99s%20Dimension%20Conjecture/build/anc). This repository adds the isolated statement, metadata and a manually triggered preflight workflow. The original release also provides the stand-alone diagnostics `CheckQuestion.lean`, `AA_Verify.lean` and `ReplayProof.lean`. Run `sh verify.sh` from that release to reproduce the independent statement comparison, axiom report and replay in an empty environment of the same Lean kernel.

## Authorship and scope of review

The author directed the work of OpenAI Codex agents, which developed the mathematical proof, wrote the Lean formalization, and drafted the manuscript. The author understands the main steps of the proof. The author takes full responsibility for the correctness of the results presented in this paper.

This is the same proof as in the preprint, not an independent second proof. Automated checks are not human peer review. No claim of priority is made here; novelty has not been independently established by these checks.

## License

The code in this repository is released under the [Apache License 2.0](LICENSE). This does not change the license of the linked preprint or its authorship.
