---
id: 0002
title: create-plan-for-research-paper
stage: plan
date: 2025-12-07
surface: {{SURFACE}}
model: {{MODEL}}
feature: 001-create-research-paper
branch: 001-create-research-paper
user: {{USER}}
command: {{COMMAND}}
labels: [{{LABELS}}]
links:
  spec: specs/001-create-research-paper/spec.md
  ticket: {{LINKS_TICKET}}
  adr: {{LINKS_ADR}}
  pr: {{LINKS_PR}}
files:
- specs/001-create-research-paper/plan.md
- specs/001-create-research-paper/research.md
- specs/001-create-research-paper/data-model.md
- specs/001-create-research-paper/quickstart.md
tests:
{{TESTS_YAML}}
---

## Prompt

{{PROMPT_TEXT}}

## Response snapshot

{{RESPONSE_TEXT}}

## Outcome

- ✅ Impact: {{OUTCOME_IMPACT}}
- 🧪 Tests: {{TESTS_SUMMARY}}
- 📁 Files: {{FILES_SUMMARY}}
- 🔁 Next prompts: {{NEXT_PROMPTS}}
- 🧠 Reflection: {{REFLECTION_NOTE}}

## Evaluation notes (flywheel)

- Failure modes observed: {{FAILURE_MODES}}
- Graders run and results (PASS/FAIL): {{GRADER_RESULTS}}
- Prompt variant (if applicable): {{PROMPT_VARIANT_ID}}
- Next experiment (smallest change to try): {{NEXT_EXPERIMENT}}
