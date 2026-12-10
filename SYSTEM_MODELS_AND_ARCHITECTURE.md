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

```mermaid
flowchart LR
    S["Student"]
    I["Instructor"]
    D["Academic Department"]
    A["ASACS"]
    C["External Calendar Applications<br/>Google Calendar / Apple Calendar"]

    S -->|Course and section selection| A
    A -->|Personalized calendar and ICS link| S

    I -->|Syllabi and assessment information| A
    A -->|Identified dates and scheduling recommendations| I

    D -->|Exam periods and schedule approvals| A
    A -->|Proposed examination schedules| D

    C -->|ICS feed request| A
    A -->|Updated academic calendar feed| C
```

### Diagram Explanation

- **Description:** The system context diagram shows the boundary of ASACS and its interactions with students, instructors, the academic department, and external calendar applications. It illustrates the major information flows between the system and its external entities.
- **Related Workflows and Requirements:** 
Workflow 1: Student Academic Calendar Subscription.
Workflow 2: Instructor Assessment Management.
Workflow 3: Academic Examination Scheduling.
- **Assumptions:**
ASACS uses simulated academic data without direct integration with university databases. External calendar updates depend on the calendar provider's refresh interval.
## 3. Use Case Diagram

```mermaid
flowchart LR
    S["◯<br/>─┼─<br/>╱ ╲<br/>Student"]
    I["◯<br/>─┼─<br/>╱ ╲<br/>Instructor"]
    D["◯<br/>─┼─<br/>╱ ╲<br/>Academic Department"]
    C["External Calendar Applications"]

    subgraph ASACS["ASACS"]
        direction TB

        UC1([Select Courses and Sections])
        UC2([View Personalized Academic Calendar])
        UC3([Subscribe to Academic Calendar])

        UC4([Manage Assessment Information])
        UC5([Review Conflicts and Date Recommendations])
        UC6([Publish Assessment Dates])

        UC7([Manage Examination Periods])
        UC8([Review and Approve Examination Schedule])

        UC9([Retrieve ICS Calendar Feed])
    end

    S --- UC1
    S --- UC2
    S --- UC3

    I --- UC4
    I --- UC5
    I --- UC6

    UC7 --- D
    UC8 --- D
    UC9 --- C

    classDef actor fill:transparent,stroke:transparent,color:#64748B,font-size:18px
    classDef student fill:#DBEAFE,stroke:#2563EB,color:#172554
    classDef instructor fill:#DCFCE7,stroke:#16A34A,color:#14532D
    classDef department fill:#F3E8FF,stroke:#9333EA,color:#581C87
    classDef external fill:#FEF3C7,stroke:#D97706,color:#78350F

    class S,I,D actor
    class UC1,UC2,UC3 student
    class UC4,UC5,UC6 instructor
    class UC7,UC8 department
    class UC9,C external

    style ASACS fill:#F8FAFC,stroke:#64748B,stroke-width:2px,color:#1E293B
    linkStyle default stroke:#475569,stroke-width:1.5px
```

### Diagram Explanation

- **Description:**
The use-case diagram illustrates the main functionalities of ASACS and the associations between its actors and use cases. It includes nine use cases within the system boundary, covering the responsibilities of students, instructors, the academic department, and external calendar applications.
- **Related Workflows and Requirements:**
Workflow 1: Select Courses and Sections, View Personalized Academic Calendar, Subscribe to Academic Calendar, Retrieve ICS Calendar Feed.
Workflow 2: Manage Assessment Information, Review Conflicts and Date Recommendations, Publish Assessment Dates.
Workflow 3: Manage Examination Periods, Review and Approve Examination Schedule.
- **Assumptions:**
The system uses simulated academic data, rule-based scheduling recommendations, and ICS subscription links for external calendar integration.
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

    S@{ shape: person, label: "Student" }
    I@{ shape: person, label: "Instructor" }
    D@{ shape: person, label: "Academic Department" }

    subgraph ASACS["ASACS System"]
        direction TB

        subgraph CLIENT["Client Side"]
            direction TB

            subgraph PL["1. Presentation Layer"]
                UI["Web Interface"]
            end
        end

        subgraph SERVER["Server Side"]
            direction TB

            subgraph AL["2. Application Layer"]
                direction LR
                CS["Calendar Subscription Service"]
                FS["ICS Feed Service"]
                AS["Assessment Service"]
                SS["Scheduling Service"]
            end

            subgraph BL["3. Business Logic Layer"]
                direction LR
                DI["Date Identification Service"]
                RE["Scheduling Rules Engine"]
            end

            subgraph DL["4. Data Layer"]
                direction TB
                DA["Data Access"]
                DB[("ASACS Database")]
                DA <--> DB
            end
        end
    end

    EC["External Calendar Applications<br/>Google Calendar / Apple Calendar"]

    S --> UI
    I --> UI
    D --> UI

    UI <-->|HTTPS| AL

    CS --> FS
    AS --> DI
    SS --> RE

    CS --> DA
    FS --> DA
    AS --> DA
    SS --> DA

    EC <-->|ICS over HTTPS| FS

    classDef actor fill:none,stroke:#3B82F6,stroke-width:2px
    classDef presentation fill:#D6EAF8,stroke:#2980B9,color:#154360
    classDef application fill:#D5F5E3,stroke:#27AE60,color:#145A32
    classDef business fill:#FCF3CF,stroke:#D4AC0D,color:#7D6608
    classDef data fill:#E8DAEF,stroke:#8E44AD,color:#512E5F
    classDef external fill:#FADBD8,stroke:#C0392B,color:#78281F

    class S,I,D actor
    class UI presentation
    class CS,FS,AS,SS application
    class DI,RE business
    class DA,DB data
    class EC external

    style ASACS fill:none,stroke:#64748B,stroke-width:2px,stroke-dasharray:5 5
    style CLIENT fill:none,stroke:#2980B9,stroke-width:2px
    style SERVER fill:none,stroke:#64748B,stroke-width:2px

    style PL fill:#EBF5FB,stroke:#2980B9,color:#154360
    style AL fill:#EAFAF1,stroke:#27AE60,color:#145A32
    style BL fill:#FEF9E7,stroke:#D4AC0D,color:#7D6608
    style DL fill:#F4ECF7,stroke:#8E44AD,color:#512E5F
```

```mermaid
flowchart TB

    S@{ shape: person, label: "Student" }
    I@{ shape: person, label: "Instructor" }
    D@{ shape: person, label: "Academic Department" }

    subgraph ASACS["ASACS System"]
        direction TB

        subgraph CLIENT["Client Side"]
            direction TB

            subgraph PL["1. Presentation Layer"]
                UI["Web Interface"]
            end
        end

        subgraph SERVER["Server Side"]
            direction TB

            subgraph AL["2. Application Layer"]
                direction LR
                CS["Calendar Subscription Service"]
                FS["ICS Feed Service"]
                AS["Assessment Service"]
                SS["Scheduling Service"]
            end

            subgraph BL["3. Business Logic Layer"]
                direction LR
                DI["Date Identification Service"]
                RE["Scheduling Rules Engine"]
            end

            subgraph DL["4. Data Layer"]
                direction TB
                DA["Data Access"]
                DB[("ASACS Database")]
                DA <----> DB
            end
        end
    end

    EC["External Calendar Applications<br/>Google Calendar / Apple Calendar"]

    S --> UI
    I --> UI
    D --> UI

    UI <-->|HTTPS| AL

    CS --> FS
    AS --> DI
    SS --> RE

    CS --> DA
    FS --> DA
    AS --> DA
    SS --> DA

    EC <-->|ICS over HTTPS| FS

    classDef actor fill:none,stroke:#3B82F6,stroke-width:2px
    classDef presentation fill:#D6EAF8,stroke:#2980B9,color:#154360
    classDef application fill:#D5F5E3,stroke:#27AE60,color:#145A32
    classDef business fill:#FCF3CF,stroke:#D4AC0D,color:#7D6608
    classDef data fill:#E8DAEF,stroke:#8E44AD,color:#512E5F
    classDef external fill:#FADBD8,stroke:#C0392B,color:#78281F

    class S,I,D actor
    class UI presentation
    class CS,FS,AS,SS application
    class DI,RE business
    class DA,DB data
    class EC external

    style ASACS fill:none,stroke:#64748B,stroke-width:2px,stroke-dasharray:5 5
    style CLIENT fill:none,stroke:#2980B9,stroke-width:2px
    style SERVER fill:none,stroke:#64748B,stroke-width:2px

    style PL fill:#EBF5FB,stroke:#2980B9,color:#154360
    style AL fill:#EAFAF1,stroke:#27AE60,color:#145A32
    style BL fill:#FEF9E7,stroke:#D4AC0D,color:#7D6608
    style DL fill:#F4ECF7,stroke:#8E44AD,color:#512E5F

    linkStyle default stroke:#64748B,stroke-width:1.8px
```



#### Diagram Explanation

- **Description:** The diagram illustrates the layered architecture of ASACS. The Presentation Layer provides the web interface for students, instructors, and academic departments. The Application Layer coordinates calendar subscriptions, assessment management, examination scheduling, and ICS feed generation. The Business Logic Layer handles assessment date identification and rule-based scheduling decisions. The Data Layer manages access to the ASACS database. External calendar applications retrieve published assessment dates through the ICS subscription feed.

- **Related Workflows and Requirements:**
  - **Workflow 1: Student Academic Calendar Subscription (FR1, FR8, FR9).** The Calendar Subscription Service manages course and section selections, while the ICS Feed Service provides personalized calendar feeds and reflects published assessment updates.
  - **Workflow 2: Instructor Assessment Management (FR2, FR3, FR4).** The Assessment Service coordinates assessment information entry, review, correction, and publication. The Date Identification Service identifies assessment dates from the provided information.
  - **Workflow 3: Academic Examination Scheduling (FR5, FR6, FR7).** The Scheduling Service coordinates examination planning and approval, while the Scheduling Rules Engine detects conflicts and generates recommendations using predefined academic scheduling rules.

- **Assumptions:** ASACS operates as a web-based application using simulated academic data. Application services and business logic are hosted within one application server. The database stores course selections, assessments, examination schedules, and related information. Scheduling recommendations are rule-based, without AI or advanced optimization algorithms. External calendar applications retrieve the latest published assessment information according to their own ICS refresh schedules. No live university database integration is required.

### 6.2 Architecture Decision and Justification

- **Selected Architectural Pattern:** Layered Architecture

ASACS adopts Layered Architecture as its primary architectural pattern, supported by client-server communication. This pattern fits the system because it separates user interaction, application services, business rules, and data management into clearly defined responsibilities. The Presentation Layer contains the Web Interface, the Application Layer manages the three main workflows and ICS feed delivery, the Business Logic Layer handles assessment date identification and scheduling rules, and the Data Layer manages persistent academic information.

The main benefit of this architecture is maintainability, since changes to the user interface or scheduling rules can be handled with limited impact on other layers. It also supports the project's incremental development approach. One limitation is the additional communication between layers, which may increase complexity and processing overhead. The team will manage this limitation by keeping the architecture small, using clear component responsibilities, and avoiding unnecessary dependencies.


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
