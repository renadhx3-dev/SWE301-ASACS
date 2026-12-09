# System Models and Software Architecture

## 1. Project and Team Information

- **Project Title:** ASACS (Automatic Student Academic Calendar System)
- **Course:** SWE301 - Software Process and Methodologies
- **Assignment:** 3 - System Models and Software Architecture
- **Group:** C
- **Team Members:**
  - Renad H Alotaibi
  - Latefa Jazaa
  - Nourah Almutairi
- **GitHub Repository:** [SWE301-ASACS](https://github.com/renadhx3-dev/SWE301-ASACS)

## 2. System Context Diagram

<!-- Insert System Context Diagram here -->

### Diagram Explanation

- **Description:**
- **Related Workflows and Requirements:**
- **Assumptions:**

## 3. Use Case Diagram

<!-- Insert Use Case Diagram here -->

### Diagram Explanation

- **Description:**
- **Related Workflows and Requirements:**
- **Assumptions:**

## 4. Sequence Diagrams

### 4.1 Student Academic Calendar Subscription

<!-- Insert Workflow 1 Sequence Diagram here -->

#### Diagram Explanation

- **Description:** Shows how a student selects courses and sections, generates a personalized ICS subscription link, and subscribes to the academic calendar using an external calendar application. The system retrieves published assessment dates through the ICS feed. If the course selection is invalid, the system displays an error message.
- **Related Workflow and Requirements:**  Workflow 1 – Student Academic Calendar Subscription.
- **Assumptions:** Course and section information is available in the system database. Published assessment dates are stored in the database. External calendar applications control their own feed refresh schedules.

  
```mermaid
sequenceDiagram
    actor Student
    participant UI as Web Interface
    participant CS as Calendar Subscription Service
    participant FS as ICS Feed Service
    participant DB as Database
    participant CA as External Calendar App

    Student->>UI: Select courses and sections
    UI->>CS: Create calendar subscription
    CS->>DB: Validate course selection
    DB-->>CS: Return course information

    alt Valid course selection
        CS->>FS: Generate ICS subscription feed
        FS->>DB: Retrieve published assessments
        DB-->>FS: Return assessment dates
        FS-->>CS: Return ICS subscription URL
        CS-->>UI: Return subscription URL
        UI-->>Student: Display subscription link

        Student->>CA: Subscribe using ICS URL
        CA->>FS: Request calendar feed
        FS->>DB: Retrieve latest assessments
        DB-->>FS: Return assessment dates
        FS-->>CA: Return ICS calendar feed
        CA-->>Student: Display academic calendar

    else Invalid course selection
        CS-->>UI: Return validation error
        UI-->>Student: Display error message
    end
```


### 4.2 Instructor Assessment Management

<!-- Insert Workflow 2 Sequence Diagram here -->

#### Diagram Explanation

- **Description:**  Shows how an instructor submits a course syllabus or assessment information, reviews the assessment dates identified by the system, makes corrections if necessary, and confirms the dates for publication. The system stores the confirmed assessment information in the database.
- **Related Workflow and Requirements:** Workflow 2 – Instructor Assessment Management.
- **Assumptions:** The instructor has access to the relevant course information. Assessment dates identified by the system require instructor review and confirmation before publication.
  ```mermaid
sequenceDiagram
    actor Instructor
    participant UI as Web Interface
    participant AS as Assessment Service
    participant DI as Date Identification Service
    participant DB as Database

    Instructor->>UI: Upload syllabus or enter assessment information
    UI->>AS: Submit assessment information
    AS->>DI: Identify assessment dates
    DI->>DI: Extract assessment dates
    DI-->>AS: Return identified dates
    AS-->>UI: Display identified assessment dates
    UI-->>Instructor: Show dates for review

    alt Assessment dates identified
        Instructor->>UI: Review assessment dates

        alt Dates are correct
            Instructor->>UI: Confirm assessment dates
            UI->>AS: Confirm assessments
            AS->>DB: Save confirmed assessments
            DB-->>AS: Save successful
            AS-->>UI: Confirm publication
            UI-->>Instructor: Display confirmation

        else Corrections are required
            Instructor->>UI: Edit assessment dates
            UI->>AS: Submit corrected dates
            AS->>DB: Save corrected assessments
            DB-->>AS: Save successful
            AS-->>UI: Return updated assessments
            UI-->>Instructor: Display updated dates
        end

    else No assessment dates identified
        AS-->>UI: Return identification error
        UI-->>Instructor: Display error message
    end
```

### 4.3 Academic Examination Scheduling

<!-- Insert Workflow 3 Sequence Diagram here -->

#### Diagram Explanation

- **Description:**
- **Related Workflow and Requirements:**
- **Assumptions:**

## 5. Class / Domain Model

<!-- Insert Class or Domain Model here -->

### Diagram Explanation

- **Description:**
- **Related Workflows and Requirements:**
- **Assumptions:**

## 6. Software Architecture

### 6.1 Architecture Diagram

<!-- Insert Architecture Diagram here -->

#### Diagram Explanation

- **Description:**
- **Related Workflows and Requirements:**
- **Assumptions:**

### 6.2 Architecture Decision and Justification

- **Selected Architectural Pattern:**

<!-- Explain why the pattern fits ASACS, how the
components map to the pattern, one benefit,
and one limitation in no more than two
short paragraphs. -->

## 7. Workflow Coverage Table

| Workflow | Related Use Case | Sequence Diagram | Main Architecture Component |
|---|---|---|---|
| W1: Student Academic Calendar Subscription | | Section 4.1 | |
| W2: Instructor Assessment Management | | Section 4.2 | |
| W3: Academic Examination Scheduling | | Section 4.3 | |

## 8. Sources, AI Use, and Team Contributions

### Sources

- [Project Proposal](PROJECT_PROPOSAL.md)
- [Sprint 1 Plan](SPRINT_1_PLAN.md)

### Generative AI Use

<!-- Document actual AI use and verification. -->

### Team Contributions

| Team Member | Contribution |
|---|---|
| Renad H Alotaibi | |
| Latefa Jazaa | |
| Nourah Almutairi | |
