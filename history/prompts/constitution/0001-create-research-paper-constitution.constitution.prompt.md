---
id: 0001
title: Create Research Paper Constitution
stage: constitution
date: 2025-12-07
surface:
model:
feature: none
branch:
user:
command: /sp.constitution
labels: [documentation]
links:
  spec: ""
  ticket: ""
  adr: ""
  pr: ""
files:
  - .specify/memory/constitution.md
  - .specify/templates/plan-template.md
  - .specify/templates/spec-template.md
  - .specify/templates/tasks-template.md
tests:
---

## Prompt

/sp.constitution Project: Research Paper on AI-Native Software Development

Core Principles:
- Ensure accuracy through verification with primary and authoritative sources.
- Maintain clarity suitable for an academic audience with a computer science background.
- Guarantee reproducibility by fully citing and documenting all claims, data, and methodologies.
- Uphold academic rigor with a strong preference for peer-reviewed sources.

Key Standards:
- Every factual statement must be traceable to a reliable reference.
- All citations must follow APA formatting guidelines.
- At least 50% of referenced materials must be peer-reviewed publications.
- Plagiarism is strictly prohibited (0% tolerance).
- Writing quality must target a Flesch-Kincaid grade level of 10–12 for readability.

Constraints:
- Total word count must fall between 5,000 and 7,000 words.
- A minimum of 15 credible sources must be included.
- Final submission must be delivered as a PDF with properly embedded citations.

Success Criteria:
- All claims and arguments are thoroughly verified against credible sources.
- Plagiarism check returns 0%.
- Submission passes academic fact-check and quality review.

## Response snapshot

I have created the project constitution and updated the project templates to align with the new research-focused principles.

- **`.specify/memory/constitution.md`**: Created a new constitution (v1.0.0) for the research paper project.
- **`.specify/templates/plan-template.md`**: Updated to a research plan template.
- **`.specify/templates/spec-template.md`**: Updated to a research proposal template.
- **`.specify/templates/tasks-template.md`**: Updated to a research task list template.

## Outcome

- ✅ Impact: The project's constitution and templates are now aligned with the goal of producing a high-quality academic research paper. This provides a solid foundation for the project.
- 🧪 Tests: N/A
- 📁 Files: 4 files updated.
- 🔁 Next prompts:
- 🧠 Reflection: The initial `create-phr.sh` bash script was incompatible with the Windows environment. I had to create a PowerShell equivalent (`create-phr.ps1`) to successfully generate the Prompt History Record. This highlights the importance of ensuring cross-platform compatibility for scripts.

## Evaluation notes (flywheel)

- Failure modes observed: "bash script execution on windows"
- Graders run and results (PASS/FAIL): "N/A"
- Prompt variant (if applicable): ""
- Next experiment (smallest change to try): ""
