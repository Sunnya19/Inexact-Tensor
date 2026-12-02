# Run 05 — итоговый отчёт

Цикл 05 завершён: **Certified Bit Complexity and Rational Growth Analysis**.

## Результаты

- **PROVED_ON_PAPER; LEAN_PARTIAL:** Theorem 5.1 — фиксированная dyadic-сетка для каждого внутреннего состояния сохраняет строгие сертификаты Run 04; не более `floor(32D/(3h tau^2))+1` тестов. State-rounding budget: `n2^(-t)<=h tau/8`; новые поля и битовые затраты явно заданы в `proof.md`.
- **PROVED_ON_PAPER; LEAN_PARTIAL:** Proposition 5.2 — точные рациональные обновления Run 04 могут иметь экспоненциальный рост знаменателя; пример даёт `k_j=5·3^(j-1)-1`, а независимый пример — `B_{j+1}=972B_j^3`.
- **PROVED_ON_PAPER; LEAN_PARTIAL:** Proposition 5.3 — явные оценки высот setup, состояний, внешних центров, тензоров, bisection endpoints и промежуточных вычислений (5.11)–(5.17).
- **PROVED_ON_PAPER; LEAN_PARTIAL:** Theorem 5.4 — для явно представимых рациональных полиномов степени `d<=p+1` с oracle (5.10) доказана консервативная bit-work оценка (5.19)–(5.20), при сохранении `epsilon`-стационарности. Формула (5.21) — лишь coarse fixed-data upper bound; polynomial-time claim отсутствует.
- **LEAN_VERIFIED:** `InexactTensor.combinedGradientState_errorBudget`, `failedDyadicGradientTest_fixedDecrease`, `fixedDyadic_outerSum`, `cubicDenominatorExponent_closedForm`. Полные теоремы остаются `LEAN_PARTIAL`.

## Неудачи и ограничения

Точные нелинейные рациональные state updates не дают полиномиального контроля bit length; округление только финального шага слишком поздно; произвольное fixed-precision округление не сохраняет строгие сертификаты. Исправление — округлять каждый update с budget, зависящим от `h,tau,R`. Не доказаны универсальный smooth-oracle theorem, sharper rates, hardware finite precision, objective optimality, convergence of iterates и полная Lean formalization. Никакой научной новизны или оптимальности не заявлено.

## Роли и проверки

Запуски ролей: Researcher — 2 вызова (первый прерван/ошибочен до артефактов, второй recovery), Skeptic — 1, Prover — 1, Reviewer — 1, Memory — 1. Reviewer: **APPROVE**, blocking findings отсутствуют, targeted correction rounds: 0. Lean: 4 counted attempts с кодами `1,1,0,0`; отдельный axiom audit: 1, code `0`; только `propext`, `Classical.choice`, `Quot.sound`, без `sorryAx`/user axioms. Статистика токенов недоступна, поэтому записана как `null` в metrics.

## Следующие направления

1. Формализовать в Lean fixed-grid invariant и valuation/height lemmas.
2. Сравнить с точным real-algebraic sampling для polynomial class.
3. Исследовать sharper bit rates и certified coefficient rounding.

Рекомендация: сохранить текущую representation-specific теорему как основной результат и не переносить её на generic smooth, compressed, floating-point или stochastic модели.
