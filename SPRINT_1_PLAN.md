
# Sprint 1 Plan

## Project and team

- **Project title:** ASACS – Automatic Student Academic Calendar System
- **Course:** SWE301 – Software Process and Methodologies
- **Group:** C
- **Team members:**
  - Renad H Alotaibi
  - Latefa Jazaa
  - Nourah Almutairi
- **GitHub Repository:** [SWE301-ASACS Repository](https://github.com/renadhx3-dev/SWE301-ASACS)
- **GitHub Project URL:** [ASACS Project Board](https://github.com/users/renadhx3-dev/projects/1)
- **Sprint dates:** November 14, 2026 – November 27, 2026

## Connection to Assignment 1

In Assignment 1, our team developed the ASACS project proposal, identifying the problem, main actors, project scope, workflows, and initial functional requirements.

In Assignment 2, we used the work completed in Assignment 1 as the foundation for creating our GitHub backlog. We translated the proposed features and requirements into 12 GitHub Issues, each with a required outcome, acceptance criteria, and a source reference to the project proposal.

The selected issues for Sprint 1 focus on important parts of the proposed system, including course and section selection, personalized ICS calendar subscriptions, and the core academic scheduling data model.

This allows us to move from project planning in Assignment 1 to organizing and preparing the work for development in Assignment 2.

## Sprint goal

The goal of Sprint 1 is to establish the foundation of ASACS by defining the core academic scheduling data model, specifying course and section selection rules, and implementing a personalized ICS calendar subscription within the integrated student workflow.

By the end of this sprint, the team aims to have reviewed specifications and a working local student workflow, supported by acceptance criteria and test scenarios where applicable.

## Selected Issues

| Issue | Assignment 1 source | Owner | Expected outcome | Reviewed acceptance criteria |
|---|---|---|---|---|
| [#1](https://github.com/renadhx3-dev/SWE301-ASACS/issues/1) | Workflow 1 / FR1 | Latefa Jazaa | Document course and section selection and update rules, with at least two test scenarios. | Course and section selection and update rules are documented, at least two test scenarios are included, and the rules are reviewed for clarity and consistency. |
| [#2](https://github.com/renadhx3-dev/SWE301-ASACS/issues/2) | Workflow 1 / FR8 | Renad H Alotaibi | Document personalized ICS subscription generation, calendar event contents, and Google/Apple Calendar subscription steps. | Link generation, assessment coverage, event details, subscription steps, and review using simulated data are specified. |
| [#9](https://github.com/renadhx3-dev/SWE301-ASACS/issues/9) | Section 4.5, Workflows 1–3 | Nourah Almutairi | Define the core academic scheduling data entities and their relationships to support student calendars, instructor assessments, and examination scheduling. | Main entities, relationships, ICS feed data, conflict detection and examination approval information are specified, with review against all three workflows required. |

## Sprint Scope Adjustment

Issue [#3](https://github.com/renadhx3-dev/SWE301-ASACS/issues/3) (FR9, calendar feed update behavior) is deferred to Sprint 2 to prioritize integration and testing of the core student workflow. The requirement remains in the product backlog. Existing feed-generation functionality is retained; formal testing of published assessment date changes and external calendar refresh behavior remains future work.

## Workflow Rules

1. Work-in-Progress (WIP) Limit: A maximum of two issues can be In Progress at the same time. If two issues are already active, the team must complete or review one before starting another.
2. Review Before Done: Each completed issue must be reviewed by another team member to confirm that its acceptance criteria are satisfied before moving it to Done.
3. Evidence Requirement: Every completed issue must include a link to supporting evidence in the shared GitHub repository, such as an updated file, commit, pull request, diagram, or test result.
4. Blocked Issues: If an issue is blocked, the assigned member must add a comment explaining the problem, the help or decision needed, and who can help resolve it.
5. Issue Completion: An issue can only be moved to Done after all acceptance criteria are satisfied, the deliverable is stored in the shared repository, another team member has reviewed the work, and supporting evidence is linked to the issue. The issue must then be closed.

## Contribution Plan

The original task assignments were revised to improve coordination during implementation and group closely related functionalities and prioritize the revised Sprint 1 scope.

1. **Renad H Alotaibi (Issue #2):** Responsible for specifying and implementing personalized ICS calendar subscriptions, generating subscription links, defining calendar event contents, and integrating the student interface with the backend and database. Issue #3 remains assigned to Renad for Sprint 2.

2. **Latefa Jazaa (Issue #1):** Responsible for defining and implementing course and section selection rules, allowing students to select and update their courses and sections, validating selections, and preparing the required test scenarios.

3. **Nourah Almutairi (Issue #9):** Responsible for reviewing the core academic scheduling data model, implementing the database components required for Sprint 1, defining the relevant entities and relationships, and preparing simulated academic data to support course selection and personalized calendar subscriptions.

All team members will collaborate on system integration, testing, peer reviews, and resolving implementation blockers. Completed work will be documented in the shared GitHub repository, with supporting evidence linked to the corresponding issues.
