
# Inexact Tensor — Research Task

## Source
references/presentation.pdf
Project 6: Inexact Tensor, slide 29/30.

## Primary objective

Prove a global convergence guarantee for an
inexact regularized tensor method of order p.

## Intermediate objectives

1. Establish a rigorous one-step decrease lemma.
2. Analyze approximate derivative oracle errors.
3. Analyze inexact solutions of inner subproblems.
4. Derive quantitative global convergence rates.
5. Formalize selected key lemmas in Lean 4.
6. Compare results with published literature.

## Source conditions

The approximate step satisfies:

m_k(s_k) <= m_k(0) - c1 ||s_k||^(p+1)

||grad m_k(s_k)|| <= c2 ||s_k||^p

The derivative oracle error is proposed as:

|(Dtilde^r f(x) - D^r f(x))[s]^r|
    <= eta_r ||s||^(p+1)

for r = 1,...,p.

The proposed conclusion is preservation of
the order of one-step decrease after:

M -> M + C * sum_r eta_r

## First research priority

Determine the precise quantifiers and
assumptions under which the proposed
oracle error bound is nontrivial.

Investigate whether the statement requires
a step-dependent, local, or restricted error model.

Do not assume that the source conditions
are sufficient without proof.

## Required final theorem

State explicitly:
- function class;
- derivative regularity assumptions;
- oracle accuracy conditions;
- inexact step conditions;
- convergence criterion;
- regularization requirements;
- quantitative convergence bound.

A rigorous counterexample is an acceptable
research result if the original claim is false.
