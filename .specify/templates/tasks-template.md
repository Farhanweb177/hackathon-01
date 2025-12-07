---
description: "Task list template for a research paper"
---

# Tasks: [RESEARCH TOPIC]

**Input**: Research Proposal from `/proposals/[topic]/proposal.md`
**Prerequisites**: A clear research question and a defined scope.

## Format: `[ID] [P?] [Phase] Description`

- **[P]**: Can run in parallel
- **[Phase]**: Which research phase this task belongs to (e.g., LitReview, Data, Writing)

## Path Conventions

- `manuscript/`: Main paper source
- `references/`: Bibliography files
- `data/`: Raw and processed data
- `notes/`: Research logs and ideas

---

## Phase 1: Foundation & Literature Review

**Goal**: Establish a strong foundation by understanding the existing body of work.

- [ ] T001 [P] Create project folder structure as defined in `plan.md`.
- [ ] T002 [P] Set up `references/library.bib` with initial seed papers.
- [ ] T003 Identify and download 15+ primary sources for the literature review.
- [ ] T004 Read and synthesize key findings from sources into `notes/lit-review-summary.md`.
- [ ] T005 Draft the "Related Work" section in `manuscript/sections/02-related-work.tex`.

---

## Phase 2: Methodology & Data Collection (if applicable)

**Goal**: Define a clear, reproducible methodology and gather the necessary data.

- [ ] T006 Finalize and document the research methodology in `manuscript/sections/03-methodology.tex`.
- [ ] T007 [P] If empirical, develop scripts/tools for data collection in `tools/`.
- [ ] T008 Execute data collection process.
- [ ] T009 Clean and prepare raw data, storing it in `data/processed/`.
- [ ] T010 Document the data collection and cleaning process in `data/README.md`.

---

## Phase 3: Analysis & Argumentation

**Goal**: Analyze the collected data/literature to form the core arguments of the paper.

- [ ] T011 Perform data analysis on the processed data.
- [ ] T012 [P] Generate initial figures and tables, storing them in `figures/`.
- [ ] T013 Outline the core arguments of the paper in `notes/argument-outline.md`.
- [ ] T014 Write the "Results" section in `manuscript/sections/04-results.tex`, linking to figures and tables.

---

## Phase 4: Manuscript Drafting

**Goal**: Write the full first draft of the research paper.

- [ ] T015 Write the "Introduction" section (`manuscript/sections/01-introduction.tex`), stating the research question and contribution.
- [ ] T016 Write the "Conclusion" section (`manuscript/sections/05-conclusion.tex`), summarizing findings and future work.
- [ ] T017 Write the abstract for the paper in `manuscript/main.tex`.
- [ ] T018 Assemble all sections into the main manuscript file (`manuscript/main.tex`) and compile the first full draft.
- [ ] T019 [P] Check all citations and references for correctness and formatting (APA style).

---

## Phase 5: Review & Submission

**Goal**: Polish the manuscript and prepare it for submission.

- [ ] T020 Perform an internal review of the full draft for clarity, accuracy, and rigor.
- [ ] T021 Run the manuscript through a plagiarism checker (target: 0%).
- [ ] T022 Address all feedback from the internal review.
- [ ] T023 Format the manuscript according to the target journal/conference guidelines.
- [ ] T024 Proofread the final manuscript for grammatical errors and typos.
- [ ] T025 Submit the final PDF.

---

## Dependencies & Execution Order

- **Phase 1 (Lit Review)** must be completed before other phases can begin.
- **Phase 2 (Methodology)** builds on the literature review.
- **Phase 3 (Analysis)** depends on the completion of data collection.
- **Phase 4 (Drafting)** can begin section by section, but the full draft requires all analysis to be complete.
- **Phase 5 (Review)** requires a complete first draft.
