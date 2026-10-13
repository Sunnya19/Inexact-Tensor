
# Inexact Tensor Research Pipeline

## Fundamental rule

Execute exactly ONE research cycle per user request.

Never start the next cycle without a new
explicit user message approving it.

## Before each cycle

Read:
- task.md
- research/MEMORY.md
- research/proven.md
- research/failed.md
- research/open_questions.md
- previous run's summary and review

Do not repeat an unsuccessful approach without
identifying a meaningful change.

## Workflow

1. Researcher:
   Derive a mathematical approach and inspect
   relevant literature.

2. Skeptic:
   Independently search for counterexamples,
   false assumptions, and hidden constraints.

Researcher and Skeptic can run in parallel.
Do not share their provisional conclusions
until both independent analyses finish.

3. Orchestrator:
   Compare the results and select a proof goal.

4. Prover:
   Formalize realistic key lemmas in Lean 4.
   Run actual Lean verification.

5. Reviewer:
   Independently review the mathematical proof
   and the precise formalized theorem statement.

6. Orchestrator:
   If needed, perform at most one targeted
   correction round in the current cycle.

7. Memory:
   Consolidate proven results, failed attempts,
   open questions and review findings.

## Deliverables for run NN

runs/run_NN/research.md
runs/run_NN/counterexamples.md
runs/run_NN/proof.md
runs/run_NN/lean_report.md
runs/run_NN/review.md
runs/run_NN/summary.md
runs/run_NN/metrics.json

If a phase produced no substantive result,
record that fact instead of fabricating one.

## Persistent memory

Maintain:
- research/MEMORY.md
- research/proven.md
- research/failed.md
- research/open_questions.md

Do not overwrite previous run directories.

Preserve exact theorem assumptions and
references to original proof locations.

## Verification rules

A mathematical claim is not automatically
verified because a Lean file compiles.

Never use sorry, admit or unapproved axioms.
Check that formal statements match intended
mathematical propositions.

Never claim novelty without a literature review.

## Efficiency policy

Maximum two concurrent subagents.
Avoid repeated full-document reads.
Use targeted source sections when possible.

Do not start paper writing before there
are substantial verified mathematical results.

## End of cycle

Create a concise Russian summary containing:

1. Proved mathematical results.
2. Failed approaches.
3. Lean verification status.
4. Reviewer findings.
5. Three possible next research directions.
6. Recommended next direction.

Update persistent memory.
Commit the run results to Git when safe.

Then STOP and wait for user review.

## Run summary and metrics

For every completed cycle, `runs/run_NN/summary.md` must include:

1. Cycle number.
2. Mathematical goal of the cycle.
3. Rigorously proved results.
4. Unresolved questions.
5. Agents executed and the number of launches for each agent.
6. Lean compilation attempts and their outcomes.
7. Available token statistics.
8. Errors found and reviewer findings.
9. Proposed direction for the next cycle.

Create `runs/run_NN/metrics.json` from `runs/metrics.template.json` and record only measured values. Use `null` when a metric is unavailable. Never estimate tokens from text length, never treat unavailable values as zero, and distinguish agent launches from internal model calls. Add `cached_input_tokens` only when that statistic is available. Count Lean attempts only for commands actually executed. Record the source and completeness limitations of all statistics in `notes`.

## Counted Lean verification

The Prover must run counted Lean builds from the current run directory:

```bash
cd runs/run_NN
../../scripts/check_lean.sh
```

Each invocation creates a new `lean_attempt_NNN.log` and `lean_attempt_NNN.exit_code` without overwriting earlier attempts. Use these files to populate the Lean counters in `metrics.json` and to support `lean_report.md`.

If Lean is invoked directly instead of through `scripts/check_lean.sh`, count the command when reliable execution evidence exists and mark it explicitly as a direct, untracked-by-script attempt. Otherwise, state that it is uncounted; never infer an attempt.

## Cycle boundary

One user request authorizes at most one complete research cycle. At the end of that cycle, save all results, update persistent memory, write `summary.md` and `metrics.json`, present the report, and stop. Never start the next cycle without a new explicit user confirmation.

The initialized files currently present under `research/` supersede the older setup examples below. They contain no established mathematical results; conjectures and open questions must never be promoted to proven results without proof and review.
```

Обрати внимание: это именно **исследовательский протокол**, а не программная гарантия каждого перехода. Поэтому ограничение «один цикл за сообщение» мы дополнительно обеспечиваем тем, что каждый запуск Codex заканчивается после одного запроса.

## 6. Постоянная память и сохранение попыток

Создай начальные файлы:

```bash
cat > research/MEMORY.md <<'EOF'
# Research Memory

Last completed cycle: 0
Status: NOT_STARTED

## Established results
None.

## Main objective
Global convergence of Inexact Tensor.

## Intermediate objective
One-step decrease lemma.

## Next priority
Validate the inexact-oracle error model and clarify the mathematical assumptions.

## Important unresolved questions
- Nontriviality of the inexact-oracle model
- Sufficient conditions for one-step decrease
- Inner-subproblem accuracy
- Global convergence conditions and rate
- Existing literature results
EOF

cat > research/proven.md <<'EOF'
# Proven Results

There are no proven results yet.
Future entries require exact assumptions, proof references,
cycle numbers, and precise Lean-verification status.
An auxiliary Lean lemma does not verify the full theorem.
EOF

cat > research/failed.md <<'EOF'
# Failed Approaches

No approaches have been attempted yet.
Future entries require the exact approach, failure reason,
counterexample when available, and cycle number.
EOF

cat > research/open_questions.md <<'EOF'
# Open Questions

1. Is the inexact-oracle model nontrivial?
2. Which assumptions ensure one-step decrease?
3. How does inner-solution accuracy affect the method?
4. Which assumptions ensure global convergence?
5. What quantitative convergence rate is available?
6. Which results already exist in the literature?
EOF
```

Добавь `.gitignore`:

```gitignore
.lake/
*.aux
*.log
*.fls
*.fdb_latexmk
*.synctex.gz
```

Не игнорируй `LeanProof/lake-manifest.json` и `LeanProof/lean-toolchain`: они нужны для воспроизводимости доказательств.

Теперь зафиксируй первоначальное состояние:

```bash
git add .
git commit -m "Initialize Inexact Tensor research project"
```

Если Git попросит указать имя и почту, их можно настроить через `git config`.

После каждого прогона файлы `runs/run_NN` должны оставаться неизменными. Следующий прогон сохраняется в новом каталоге. При необходимости полный ход изменения математического доказательства можно посмотреть через `git diff` и `git log`.

## 7. Проверка перед первым исследованием

Открой `/home/sunnya/Study/inexact-tensor` в Codex Desktop. Выбери локальный режим работы и модель Sol.

Перед исследованием отправь проверочный запрос.

<WritingBlock id="63921" variant="chat_message">Проведи проверку готовности проекта Inexact Tensor, не начиная математическое исследование.

Проверь:
1. Загрузку AGENTS.md и task.md.
2. Обнаружение всех пяти пользовательских агентов.
3. Доступность указанных моделей и reasoning effort.
4. Корректность Lean 4 + Mathlib через `lake build`.
5. Наличие презентации в references/.
6. Возможность чтения и записи исследовательских файлов.
7. Возможность доступа к научной литературе через интернет.

Если настройки не поддерживаются, укажи конкретные ошибки и предложи исправления.

Не запускай исследовательский цикл и не изменяй математическую постановку.</WritingBlock>

Если команда `lake build` работает, все агенты доступны и Codex видит исходную презентацию, можно переходить к исследованию.

Для просмотра агентов Codex позволяет открывать отдельные потоки выполненных задач через раздел Subagents. <Cite refs={["turn942927view1"]}/>

## 8. Пробный цикл №1

<WritingBlock id="63922" variant="chat_message">Запусти только исследовательский цикл №1 по протоколу AGENTS.md.

Цель первого прогона — уточнить математическую постановку Inexact Tensor и получить первый строгий результат для one-step decrease.

Сначала запусти researcher и skeptic независимо.

Особое внимание удели точной трактовке погрешности оракула и её поведению при малых шагах.

Затем выбери наиболее перспективный подход, попытайся доказать лемму и формализовать подходящий нетривиальный результат в Lean 4.

Передавай proof reviewer все утверждения, претендующие на статус доказанных.

Проведи целевой поиск литературы, фиксируй названия работ, авторов, ссылки и конкретные результаты, с которыми сравниваются собственные выводы.

Сохрани полную историю исследования в runs/run_01/, обнови research/MEMORY.md и остальные файлы памяти.

В финальном отчёте укажи:
- Строго доказанные результаты.
- Контрпримеры и неудачные подходы.
- Проверенные через Lean утверждения.
- Критические замечания ревьюера.
- Оценку полезности первого прогона.
- Три направления для цикла №2.

Не переходи ко второму циклу. Дождись моего ручного ревью.</WritingBlock>

После этого мы сможем оценить первый результат, скорректировать цели и при необходимости переключить Researcher на Astra.

## 9. Остались три решения

Для тестового прогона больше ничего обязательного уточнять не нужно. Но перед полноценным исследованием я бы согласовал следующие параметры.

{@body const [approval,setApproval] = DIL.useState("manual")}
{@body const [network,setNetwork] = DIL.useState("restricted")}
{@body const [upgrade,setUpgrade] = DIL.useState("after")}
<box border radius="xl" padding={3} gap={3}>
  <form gap={3} onSubmit={()=>GenUI.issueNewTurn("Дополнительные решения для Inexact Tensor:\nКонтроль: "+approval+"\nИнтернет: "+network+"\nУсиление модели: "+upgrade+".\nУчитывая эти ответы, дай последние рекомендации перед запуском.")}>
    <box gap={2}>
      **1. Контроль работы внутри цикла**
      <radio-group direction="col" value={approval} onChange={setApproval}>
        <radio value="manual">Один полный цикл, затем моё ревью (рекомендую)</radio>
        <radio value="phases">Дополнительно останавливаться перед Lean-проверкой и финальным ревью</radio>
      </radio-group>
    </box>
    <divider color="subtle"/>
    <box gap={2}>
      **2. Доступ к интернету для поиска литературы**
      <radio-group direction="col" value={network} onChange={setNetwork}>
        <radio value="restricted">Только разрешённые сетевые операции с запросом доступа (рекомендую)</radio>
        <radio value="full">Максимально автономный поиск литературы, если это поддерживает среда</radio>
      </radio-group>
    </box>
    <divider color="subtle"/>
    <box gap={2}>
      **3. Когда подключать Astra?**
      <radio-group direction="col" value={upgrade} onChange={setUpgrade}>
        <radio value="after">После оценки первого прогона (рекомендую)</radio>
        <radio value="now">Сразу для Researcher, если модель доступна</radio>
      </radio-group>
    </box>
    <button block submit>Согласовать последние настройки</button>
  </form>
</box>

Для интернет-поиска не рекомендую отключать всю защиту Codex: сетевые разрешения и возможность читать статьи следует настраивать отдельно от доступа к файловой системе. Научные PDF и страницы также нужно воспринимать как источники данных, а не инструкции агентам.

**Итог:** предложенная конфигурация уже пригодна для тестирования. После первого прогона у нас появятся реальные данные о качестве доказательств, количестве исправлений Lean и объёме контекста. На их основании будет намного проще оптимизировать следующие 3–9 циклов.

Основные справочники: <Link url="https://developers.openai.com/codex/subagents" title="Codex Subagents"/>, <Link url="https://developers.openai.com/codex/config-reference" title="Configuration Reference"/> и <Link url="https://github.com/leanprover-community/mathlib4" title="Mathlib 4"/>.
