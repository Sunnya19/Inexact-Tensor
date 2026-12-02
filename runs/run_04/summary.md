# Итоги исследовательского цикла 04

## Статус цикла

- Цикл завершён: цель — effective inner solver and computational complexity.
- `PROVED_ON_PAPER`, `LEAN_PARTIAL`: rounded-GD завершается за
  `floor(32D/(3h tau^2))+1` тестов и выдаёт оба строгих сертификата.
- `PROVED_ON_PAPER`, `LEAN_PARTIAL`: условная unit-rational общая оценка (7.5);
  polynomial oracle (8.2) узок и не является универсальным.
- `REJECTED`: coefficient-independent fixed-step GD; явный случай `p=2`
  расходится. Коэффициентно-зависимый локальный шаг и строгий запас обязательны.
- Even-`p` проблема иррационального радиального множителя закрыта рациональной
  бисекцией с допуском `tau/4`; все query points остаются рациональными.
- Reviewer: **APPROVE**, targeted correction rounds: 0. Все пять ролей
  (Researcher, Skeptic, Prover, Reviewer, Memory) запущены по одному разу.
- Lean: 2/2 counted builds и 2/2 axiom audits успешны; шесть деклараций
  `LEAN_VERIFIED`, полный результат `LEAN_PARTIAL`; только `propext`,
  `Classical.choice`, `Quot.sound`.
- `OPEN`: bit/rational growth, sample complexity, universal smooth oracle,
  sharp rates, full Lean loop/analysis, objective optimality, iterate convergence.
- Token statistics unavailable: все поля токенов `null`.
- Фактические запуски: Researcher 1, Skeptic 1, Prover 1, Reviewer 1,
  Memory 1; внутренних model-call counts интерфейс не предоставляет.

## Следующие направления

1. Формализовать аналитические оценки и полный inner loop в Lean.
2. Вывести certified bit-cost и рост рациональных числителей/знаменателей.
3. Проверить универсальный certified derivative oracle для более широкого smooth класса.

Рекомендация: считать (7.5) только условной unit-rational теоремой и не
закрывать OPEN obligations без новых явных предположений.
