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

- **Description:** Shows how the academic department requests examination schedule recommendations, reviews the proposed dates and scheduling conflicts, makes adjustments when necessary, and approves the final examination schedule. The system generates recommendations using predefined scheduling rules based on course difficulty, shared student enrollment, available examination periods, and student academic workload.

- **Related Workflow and Requirements:** Workflow 3 – Academic Examination Scheduling.

- **Assumptions:** Course information and scheduling data are available in the system database. Scheduling recommendations are generated using predefined rules rather than AI or advanced optimization algorithms. The academic department is responsible for reviewing and approving the official examination schedule.

```mermaid
sequenceDiagram
    actor Department as Academic Department
    participant UI as Web Interface
    participant SS as Scheduling Service
    participant RE as Scheduling Rules Engine
    participant DB as Database

    Department->>UI: Request examination schedule recommendations
    UI->>SS: Generate schedule recommendations
    SS->>DB: Retrieve course and assessment information
    DB-->>SS: Return scheduling data
    SS->>RE: Evaluate scheduling rules
    RE->>RE: Check difficulty, shared enrollment, exam periods and workload
    RE->>RE: Detect scheduling conflicts
    RE-->>SS: Return recommendations and conflicts
    SS-->>UI: Display proposed examination dates
    UI-->>Department: Show recommendations

    Department->>UI: Review proposed schedule

    alt Schedule is acceptable
        Department->>UI: Approve examination schedule
        UI->>SS: Approve schedule
        SS->>DB: Save approved schedule
        DB-->>SS: Save successful
        SS-->>UI: Schedule approved
        UI-->>Department: Display approval confirmation

    else Adjustments are required
        Department->>UI: Modify proposed examination dates
        UI->>SS: Submit modified schedule
        SS->>RE: Validate updated schedule

        alt No scheduling conflicts
            RE-->>SS: Schedule is valid
            SS->>DB: Save updated schedule
            DB-->>SS: Save successful
            SS-->>UI: Return updated schedule
            UI-->>Department: Display updated schedule

        else Conflicts detected
            RE-->>SS: Return conflict warnings
            SS-->>UI: Display scheduling conflicts
            UI-->>Department: Show conflict warnings
        end
    end


```

## 5. Class / Domain Model


```mermaid
classDiagram
    direction TB

    class Student {
        String studentId
        String name
    }

    class Instructor {
        String instructorId
        String name
    }

    class AcademicDepartment {
        String departmentId
        String name
    }

    class Course {
        String courseId
        String courseName
        int difficultyRating
    }

    class Section {
        String sectionId
        String sectionNumber
    }

    class CourseSelection {
        String selectionId
        DateTime selectedAt
    }

    class Assessment {
        String assessmentId
        String title
        String assessmentType
        DateTime assessmentDate
        String status
    }

    class CalendarFeed {
        String feedId
        String subscriptionURL
        DateTime lastUpdated
    }

    class ExamPeriod {
        String periodId
        Date startDate
        Date endDate
    }

    class SchedulingRecommendation {
        String recommendationId
        DateTime suggestedDate
        Boolean conflictDetected
        String status
    }

    Student "1" -- "0..*" CourseSelection : makes
    CourseSelection "0..*" -- "1" Section : selects
    Student "1" -- "0..1" CalendarFeed : owns
    Course "1" -- "1..*" Section : contains
    Instructor "1" -- "0..*" Section : teaches
    Section "1..*" -- "0..*" Assessment : includes
    AcademicDepartment "1" -- "0..*" ExamPeriod : manages
    AcademicDepartment "1" -- "0..*" SchedulingRecommendation : reviews
    Assessment "1" -- "0..*" SchedulingRecommendation : receives
    ExamPeriod "1" -- "0..*" SchedulingRecommendation : constrains
    CalendarFeed ..> Assessment : includes published dates
```


### Diagram Explanation

- **Description:** The domain model represents ten core entities of ASACS, including their attributes, relationships, and multiplicities. Students select course sections and create personalized ICS calendar subscriptions. Instructors manage assessments, while the academic department reviews scheduling recommendations and approves official examination dates.

- **Related Workflows and Requirements:**
  - Workflow 1: Student Academic Calendar Subscription (FR1, FR8, FR9).
  - Workflow 2: Instructor Assessment Management (FR2, FR3, FR4).
  - Workflow 3: Academic Examination Scheduling (FR5, FR6, FR7).

- **Assumptions:** The system uses simulated academic data and student course selections. Course difficulty is represented by a rating from 1 to 5. An assessment may apply to multiple sections of the same course. Each student has at most one personalized ICS calendar feed containing published assessments from their selected sections. Official examination dates require academic department approval before publication.
## 6. Software Architecture

### 6.1 Architecture Diagram

```mermaid
flowchart TB

    S[Student]
    I[Instructor]
    D[Academic Department]
    EC[Google Calendar / Apple Calendar]

    subgraph ASACS["ASACS System"]

        subgraph Client["Client Side"]
            UI[Web Interface]
        end

        subgraph Server["ASACS Server"]

            subgraph Application["Application Layer"]
                CS[Calendar Subscription Service - W1]
                AS[Assessment Service - W2]
                SS[Scheduling Service - W3]
            end

            subgraph Business["Business and Processing Layer"]
                FS[ICS Feed Service]
                DI[Date Identification Service]
                RE[Scheduling Rules Engine]
            end

            DA[Data Access Layer]

        end

        DB[(ASACS Database)]

    end

    S --> UI
    I --> UI
    D --> UI

    UI <-->|HTTPS| CS
    UI <-->|HTTPS| AS
    UI <-->|HTTPS| SS

    CS --> FS
    AS --> DI
    SS --> RE

    CS --> DA
    AS --> DA
    SS --> DA
    FS --> DA

    DA <-->|Read and Write| DB

    EC -->|Request ICS Feed| FS
    FS -->|Return Latest Published Events| EC
```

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
