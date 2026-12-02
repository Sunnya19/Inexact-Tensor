# Lean report — Run 05

## Статус

Полные Theorem 5.1, Proposition 5.2, Proposition 5.3 и Theorem 5.4 из
`proof.md` имеют Lean-статус **LEAN_PARTIAL**. Lean 4 проверяет
четыре новых малых алгебраических ядра: сложение бюджетов
градиентной и state-rounding ошибок, точную константу
убывания `21/128`, замкнутость фиксированной диадической
сетки под конечными внешними суммами и замкнутую формулу
кубической рекурсии показателей знаменателя.

Файл доказательств: `LeanProof/LeanProof/Basic.lean`.
Файл воспроизводимого аудита: `LeanProof/LeanProof/AxiomAudit.lean`.

## Новые проверенные декларации

1. `InexactTensor.combinedGradientState_errorBudget` — **LEAN_VERIFIED**.
   Для `h>0`, если

   `gradientError ≤ τ/8`, `stateError ≤ hτ/8`,

   Lean доказывает

   `gradientError + stateError/h ≤ τ/4`.

   Это точно скалярное ядро объединения двух допусков в
   Theorem 5.1. Нормовое неравенство, связь `stateError` с
   координатным floor-rounding и выбор `t` остаются вне Lean.

2. `InexactTensor.failedDyadicGradientTest_fixedDecrease` —
   **LEAN_VERIFIED**. При `h>0`, `τ>0`, неотрицательных
   нормах, гипотезах

   `3τ/4 < vNorm`, `vNorm ≤ gNorm+approximationError`,
   `approximationError ≤ τ/8`, `effectiveError ≤ τ/4`

   и явной error-sensitive descent-оценке Lean выводит сначала
   `5τ/8<gNorm`, затем точно

   `qNext < qCurrent - 21hτ²/128`.

   Разделение `approximationError` и `effectiveError` существенно:
   более сильная gradient separation использует только ошибку
   вычисления градиента `τ/8`, а descent-тест учитывает ещё и
   округление состояния.

3. `InexactTensor.fixedDyadic_outerSum` — **LEAN_VERIFIED**. Для
   `B≠0`, любого конечного `s` и целых приращений `z_i`
   формально проверена точная identity

   `A/B + Σ_i z_i/2^t = (A 2^t + B Σ_i z_i)/(B 2^t)`.

   Следовательно, общий знаменатель `B 2^t` не зависит от
   числа внешних сложений. Это algebraic denominator witness;
   Lean-теорема не оценивает битовую длину числителя.

4. `InexactTensor.cubicDenominatorExponent_closedForm` —
   **LEAN_VERIFIED**. Для целочисленной последовательности,
   удовлетворяющей `k 1=4` и `k(j+1)=3k(j)+2` при `j≥1`,
   Lean доказывает для всех `j≥1`

   `k j = 5·3^(j-1)-1`.

   Это точная recurrence-часть Proposition 5.2. Вывод самой
   рекурсии из 2-adic valuation рациональных итератов в Lean не
   формализован.

Ни одна новая или ранее аудированная декларация не
содержит `sorry`, `admit`, `sorryAx` или нового пользовательского
`axiom`.

## Учтённые сборки

Все counted builds запущены строго из `runs/run_05` командой
`../../scripts/check_lean.sh`. Использованы pinned
`LeanProof/lean-toolchain` и `LeanProof/lake-manifest.json`.

| Попытка | Лог | Код | Результат |
|---:|---|---:|---|
| 001 | `lean_attempt_001.log` | 1 | failure: синтаксис finite sum и неверно выбранная форма rewrite в recurrence proof |
| 002 | `lean_attempt_002.log` | 1 | failure: оставшийся parser error для bounded sum и ненормализованный натуральный показатель |
| 003 | `lean_attempt_003.log` | 0 | success, 9049 jobs; все четыре декларации; помимо стиля импорта был неиспользуемый тактический хвост |
| 004 | `lean_attempt_004.log` | 0 | **final success**, 9049 jobs; только прежнее style-warning об импорте всего `Mathlib` |

Итого: 4 фактические counted-попытки; 2 failed, 2 succeeded.
Неучтённые прямые запуски Lean в Run 05 не выполнялись.

## Отдельный аудит аксиом

Из `runs/run_05` отдельно выполнен
`../../scripts/check_axioms.sh`; его вывод сохранён через `tee`.
Этот запуск не увеличивает счётчик Lean-build.

| Аудит | Лог | Код | Объём |
|---:|---|---:|---|
| 001 | `axiom_audit_001.log` | 0 | success; финальные 27 деклараций: 23 прежних и 4 новых Run 05 |

Результат для каждой новой декларации:

| Декларация | Разрешённые фундаментальные аксиомы | Пользовательские аксиомы |
|---|---|---|
| `combinedGradientState_errorBudget` | `propext`, `Classical.choice`, `Quot.sound` | нет |
| `failedDyadicGradientTest_fixedDecrease` | `propext`, `Classical.choice`, `Quot.sound` | нет |
| `fixedDyadic_outerSum` | `propext`, `Classical.choice`, `Quot.sound` | нет |
| `cubicDenominatorExponent_closedForm` | `propext`, `Quot.sound` | нет |

`sorryAx` отсутствует. Встроенный scan всех
`LeanProof/**/*.lean` не нашёл `sorry`, `admit` или пользовательских
`axiom`. Аудит завершился сообщением
`Axiom audit passed: no sorryAx or unapproved user axioms.`

## Точная граница формализации

В Run 05 **не формализованы**:

- аналитические оценки `q`, `Dq` и `D²q` на `R`/`2R`-шарах,
  descent lemma на каждом сегменте и нормовые оценки floor-rounding;
- выбор общей сетки `t`, сам inner loop, его инвариант
  `q(s_j)<0`, переход от squared-norm теста к нормовому и полный
  вывод обоих строгих FRTM-сертификатов;
- рациональная бисекция квадратного корня для чётного `p`,
  её ошибка, высота endpoints и битовая стоимость;
- вывод 2-adic recurrence из конкретной квартической
  рациональной итерации, ненулевые градиентные остатки конечных
  префиксов и lower-bound по битовой длине;
- правила высот (5.8), все явные рекурсии высот (5.11),
  оценки состояний, тензоров и промежуточных вычислений
  (5.12)--(5.17), а также schoolbook integer/rational bit-cost model;
- конкретный polynomial derivative oracle, его operator-error
  certificate, подсчёт dense output size и primitive bit cost;
- полная композиция с внешним FRTM, гарантия
  `‖Df(z)‖≤ε`, bundle/test bounds (5.18), полная bit-work формула
  (5.19)--(5.20) и грубый асимптотический вывод (5.21).

Поэтому только четыре точно перечисленных новых
декларации имеют статус **LEAN_VERIFIED**. Полные Run 05
математические и алгоритмические утверждения остаются
**LEAN_PARTIAL**; успешная сборка не повышает их формальный статус.
