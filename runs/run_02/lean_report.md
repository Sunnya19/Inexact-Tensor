# Lean report — Run 02

## Статус

**LEAN_PARTIAL** для полной аналитической gradient-transfer lemma из
`research/CHECKPOINT.md`.

Lean 4 проверяет весь конечномерный нормовый перенос после явного задания
точной ковекторной декомпозиции и оценок её слагаемых, а также переход от
partial-contraction bound к диагональной скалярной оценке. Lean не выводит в
этом цикле эти входные оценки из предположений о производных функции. Поэтому
формальная проверка не охватывает Taylor remainder, дифференцирование
тензорного полинома и регуляризатора или реализуемость оракула.

Файл доказательств: `LeanProof/LeanProof/Basic.lean`.

## Новые проверенные декларации

1. `InexactTensor.gradientTransfer_of_exactDecomposition`.
   Для любого нормированного аддитивного коммутативного пространства `G`,
   `errors : Fin p → G` и точной декомпозиции

   `gNext = gModel + taylorRemainder + regularizerGradient + ∑ i, errors i`

   из оценок

   - `‖gModel‖ ≤ c₂ H`,
   - `‖taylorRemainder‖ ≤ (Lp / p!) H`,
   - `‖regularizerGradient‖ ≤ (M / p!) H`,
   - `‖errors i‖ ≤ (κ i / i!) H`

   выводится точная конечная оценка

   `‖gNext‖ ≤ (c₂ + Lp/p! + M/p! + ∑ i, κ i/i!) H`.

   Индекс `i : Fin p` соответствует порядку производной `r=i+1`, поэтому
   `i!=(r-1)!`. Теорема применима, в частности, к пространству ковекторов.

2. `InexactTensor.covectorGradientTransfer`.
   Специализация на `E →L[ℝ] ℝ` с точными знаками математической формулы

   `dfNext = modelGradient - regularizerGradient - ∑ i, errors i + remainder`.

   Lean проверяет заключение в требуемой сгруппированной форме

   `‖dfNext‖ ≤ (c₂ + (Lp+M)/p! + ∑ i, κ i/i!) H`.

   При `H=‖s‖^p` это в точности конечносуммарная часть заявленной
   gradient-transfer lemma.

3. `InexactTensor.diagonalScalarBound_of_partialContractionBound`.
   Для непрерывного линейного функционала `A : E →L[ℝ] ℝ` Lean проверяет

   `‖A‖ ≤ κ H  →  |A s| ≤ (κ H) ‖s‖`.

   Это формальный переход от нормы частичного сокращения к диагональному
   скалярному значению в последнем слоте.

4. `InexactTensor.diagonalPowerBound_of_partialContractionBound`.
   Проверена требуемая степенная специализация

   `‖A‖ ≤ κ ‖s‖^p  →  |A s| ≤ κ ‖s‖^(p+1)`.

5. `InexactTensor.zeroStep_stationary_of_covectorDecomposition`.
   Если точная ковекторная декомпозиция и все сертификаты предыдущей теоремы
   выполняются при масштабе `H=0`, Lean доказывает `dfNext=0`. Это условная
   корректность zero-step certificate, но не доказательство того, что
   неточный оракул может выдать такие сертификаты.

6. `InexactTensor.pOne_gradientTransfer`.
   Для вещественного гильбертова пространства проверена полная векторная
   алгебра случая `p=1`. Из

   - `modelGradient = gApprox + M • s`, `M≥0`,
   - `‖modelGradient‖ ≤ c₂‖s‖`,
   - `‖gNext-gBase‖ ≤ L‖s‖`,
   - `‖gApprox-gBase‖ ≤ κ‖s‖`

   следует `‖gNext‖ ≤ (c₂+L+M+κ)‖s‖`.

7. `InexactTensor.pOne_zeroStep_stationary`.
   Для тех же `p=1` гипотез при `s=0` проверено `gNext=0`.

Ни одна декларация не содержит `sorry`, `admit`, `sorryAx` или нового
пользовательского `axiom`.

## Учтённые сборки

Обе команды были запущены строго из `runs/run_02` как
`../../scripts/check_lean.sh` с pinned toolchain из `LeanProof/lean-toolchain` и
зафиксированным `LeanProof/lake-manifest.json`.

| Попытка | Лог | Код | Результат |
|---:|---|---:|---|
| 001 | `lean_attempt_001.log` | 0 | success, 9049 jobs |
| 002 | `lean_attempt_002.log` | 0 | success, 9049 jobs |

Итого: 2 фактические попытки, 2 успешные, 0 неуспешных. Единственное
предупреждение обеих сборок относится к стилю импорта всего `Mathlib`; ошибок
или незакрытых целей нет.

## Аудит аксиом

Отдельно, без увеличения счётчика сборок, из `runs/run_02` выполнена команда
`../../scripts/check_axioms.sh`. Выход сохранён в `axiom_audit_001.log`, код
возврата `0` — в `axiom_audit_001.exit_code`.

Проверены все десять деклараций из `LeanProof/LeanProof/AxiomAudit.lean`: три
декларации Run 01 и семь новых деклараций Run 02. Для каждой Lean сообщает
только разрешённые стандартные основания:

- `propext`;
- `Classical.choice`;
- `Quot.sound`.

Пользовательских аксиом и `sorryAx` нет. Отдельный forbidden-placeholder scan
по всем `LeanProof/**/*.lean` также завершился без находок.

## Точная граница формализации

В Run 02 **не формализованы**:

- вывод gradient Taylor remainder
  `‖R‖ ≤ (Lp/p!)‖s‖^p` из `C^p` и Lipschitz-непрерывности `D^p f` на отрезке;
- представление симметричных производных как непрерывных многолинейных форм,
  операция повторного partial contraction и тождество производной тензорного
  полинома;
- вычисление производной регуляризатора
  `M/(p+1)! · ‖u‖^(p+1)` в евклидовом пространстве и её норма в точке `s`;
- существование шага, удовлетворяющего model-decrease и model-gradient
  certificates;
- реализуемость partial-contraction oracle, адаптивное уточнение производных и
  конечность внутреннего цикла;
- совместимость с value-decrease theorem как утверждение об одном полностью
  специфицированном алгоритме;
- телескопирование, критерий выдачи результата и условная сложность
  `O(ε^(-(p+1)/p))`.

Следовательно, конечносуммарное ядро gradient-transfer lemma и его условный
zero-step вывод имеют статус **LEAN_VERIFIED** как точно перечисленные
декларации, но полное аналитическое утверждение из функции `f` и алгоритмическая
реализуемость сохраняют статус **LEAN_PARTIAL/OPEN** соответственно.
