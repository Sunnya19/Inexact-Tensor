# Run 05 — Researcher record

Status: Researcher phase complete; proposed mathematical results are
`PROVED_ON_PAPER`, pending independent Reviewer assessment. The exact
statements and complete paper arguments are in `proof.md`.
No claim of scientific novelty is made.

The focused advance is a fixed-dyadic-state implementation of Run 04's
rounded-gradient solver. Run 04 rounded only its irrational radial gradient;
its exact rational state updates did not prevent denominator growth. The
minimal proposed modification also rounds each inner state, spending half
the existing absolute-gradient error budget on that rounding. This retains
the original strict certificates and outer FRTM theorem.

Mandatory context read: `AGENTS.md`, `task.md`, all six persistent research
files, Run 01–03 summaries, and Run 04 proof, review, literature comparison,
and summary. Researcher/Skeptic conclusions have not been exchanged.

The bit model will use signed binary integers, rational pairs, schoolbook
integer arithmetic, and exact rational comparisons. It will distinguish an
explicit upper bound from polynomial time in binary input length. A supplied
valid global lower bound remains a promise, not an algorithm for testing
polynomial nonnegativity. All epsilon-dependent bounds will remain visible.

The represented polynomial class of Run 04 is the concrete target. A
universal smooth oracle and stochastic sample complexity remain out of scope.

## Results proposed for review

1. Theorem 5.1: choose a common dyadic state grid with `n 2^(-t)<=h tau/8`,
   and evaluate inner gradients to error `tau/8`. Rounding each update
   preserves the Run 04 test count, strict model decrease, and strict
   relative gradient certificate. The initial negative margin is at least
   `255 h b^2/512`; failed tests decrease the augmented model by more than
   `21 h tau^2/128`.
2. Proposition 5.2: a valid quartic example gives reduced-denominator
   exponent `5*3^(j-1)-1` under the original exact rational updates. Exact
   rational arithmetic alone is therefore insufficient to control bit size
   polynomially in the number of inner steps.
3. Proposition 5.3: explicit input-height recurrences (5.11), state/outer
   lengths (5.13)–(5.14), tensor coefficient lengths (5.15), bisection
   endpoint lengths, and all intermediate lengths (5.17). The outer
   denominator divides `den(x0_i)2^t`, independent of the outer count.
4. Theorem 5.4: the original represented-polynomial oracle plus fixed-grid
   inner solver yields the explicit bit upper bound (5.19). It distinguishes
   at most `pQ` derivative requests, unit-rational operation counts, binary
   arithmetic, and absence of stochastic sampling. The theorem preserves
   epsilon-stationarity and makes no optimality claim.

The main bound includes all epsilon-dependent constants explicitly. The
optional coarse fixed-data exponent is (5.21); even for dyadic epsilon it
is exponential in the precision bit count, so it is not polynomial time
in binary input length. Tensor compression, universal or stochastic oracles,
hardware floating point, and full Lean bit-machine formalization remain OPEN.

Primary sources checked: Boumal–Absil–Cartis Theorems 3/5 and Corollary 6;
Hollender–Zampetakis Lemma 1 and Theorem 3.1; Gratton–Toint Theorem A.6;
Birgin et al. Theorem 2.5. Exact real-algebraic sampling remains a stated
comparison limitation, not an asserted novelty gap.

No Skeptic findings were read or exchanged during the independent phase.
No Lean commands or git commits were run by Researcher.
