# Student Skill-Gap Analysis and Placement Management System

## 1. Project title

**Skill Bridge: Student Skill-Gap Analysis and Placement Management System**

| Project detail     | Value                          |
| ------------------ | ------------------------------ |
| Platform           | Salesforce Developer Edition   |
| Project type       | Individual Salesforce capstone |
| Documentation date | 6 December 2026                |

## 2. Problem statement

Colleges and placement teams coordinate student skills, employer vacancies, and placement applications across spreadsheets, paper registers, email, and phone calls. Student profiles and skill records are maintained separately from job requirements, so staff must compare them manually. As a result, skills can be missed or entered inconsistently, and students may be considered for roles without a clear view of eligibility. Application status and dates can become stale when updates are spread across files, making it difficult for coordinators to identify duplicate applications or report current placement activity. Employers also lack a consistent view of which open roles fit the available student skills. Managers spend time reconciling records instead of reviewing placement progress, and leadership cannot easily compare applications across employers or student registrations across departments. Skill Bridge addresses this coordination problem by keeping the core college, student, skill, company, job, and application records in Salesforce and providing a repeatable skill-match and application workflow. The deployed implementation covers the core workflow, a role hierarchy, persona permission sets, record sharing, reports, and a dashboard. Test-user access verification, several advanced automation and analytics rubric items, and the final narrated submission video remain incomplete.

## 3. Proposed business solution

**Skill Bridge needs a Salesforce Platform solution that gives it:**

1. A shared record system for colleges, students, skills, employers, jobs, and applications.
2. A repeatable comparison of student skills against job requirements, including a match percentage and CGPA eligibility result.
3. A controlled application process that prevents duplicate applications and rejects closed jobs or applicants below a job's minimum CGPA.
4. A Lightning placement workspace where staff can review matches and submit eligible applications.
5. Application and student-registration reports with a dashboard for placement activity and registration trends.

## 4. Personas

The personas below describe the intended operating model from the SkillWallet reference. The application currently has one permission set and does not yet implement the approval limits, regional sharing, or read-only reviewer controls described here.

| Persona                    | What they do in the system                                                          | Who plays it in a Developer Edition org                                                                              |
| -------------------------- | ----------------------------------------------------------------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| Placement coordinator      | Maintains student/job information and reviews matches and applications.             | System Administrator (project owner) during the demo; specialist test user after setup.                              |
| Placement manager          | Reviews routine placement work and approves decisions within an assigned limit.     | Test User A, Salesforce licence; manager role/permission configuration is still required.                            |
| Regional placement manager | Reviews placement activity for a region and handles escalations within that region. | Test User A, Salesforce licence, switching role/group configuration; not yet configured.                             |
| Read-only reviewer         | Reviews project records and reports without editing business data.                  | `Skill_Bridge_Reviewer` permission set and `Skill_Bridge_Read_Only` PSG are deployed; no test user is assigned.      |
| Executive approver         | Reviews escalated decisions above the placement manager's limit.                    | Test User A, Salesforce licence, switching role/permission configuration; approval process is still required.        |
| Student/college specialist | Maintains student, college, and skill records.                                      | Test User B, Salesforce Platform licence; create the user and configure access before claiming this persona is live. |
| Employer/job specialist    | Maintains company and job records.                                                  | Test User C, Salesforce Platform licence; create the user and configure access before claiming this persona is live. |

The reference specifies at least five personas and uses Test User A for several manager personas. Test Users A, B, and C must be created in the org and their licence availability checked before this access model can be demonstrated. Salesforce Platform licences cannot access Cases, Leads, Opportunities, or Quotes.

## 5. Before Sprint 1 (setup)

Before expanding the implementation:

- Check licence counts in **Setup → Company Information → User Licenses**.
- Create Test Users A, B, and C with the available Salesforce and Salesforce Platform licences.
- Enable State and Country/Territory Picklists if the final address model uses them.
- Enable and verify any additional Salesforce feature needed by the chosen stories.
- Confirm the org alias and deployment target, and keep credentials out of source control.

The project and security metadata were deployed to the `SkillBridge` Developer Edition org. The three test-user setup and login-based access checks have not been completed.

## 6. Data model

### Current model diagram

Solid arrows represent master-detail relationships. Dotted arrows represent lookup relationships.

```mermaid
erDiagram
    ACCOUNT ||..o{ COMPANY : "lookup"
    CONTACT ||..o{ STUDENT : "lookup"
    CONTACT ||..o{ JOB : "recruiter lookup"
    COLLEGE ||--o{ STUDENT : "master-detail"
    STUDENT ||--o{ SKILL : "master-detail"
    STUDENT ||--o{ APPLICATION : "master-detail"
    JOB ||--o{ APPLICATION : "master-detail"
    COMPANY ||..o{ JOB : "lookup"
    USER ||..o{ APPLICATION : "reviewer lookup"
```

**Project source model count:** 6 custom objects, 4 master-detail relationships, 5 lookup relationships, and 1 junction object (`Application__c`, connecting `Student__c` and `Job__c`). It now references the standard `Account`, `Contact`, and `User` objects. Four optional lookup fields were added to the source: `Company__c.Account__c`, `Student__c.Contact__c`, `Job__c.Recruiter_Contact__c`, and `Application__c.Reviewed_By__c`.

| Object           | Type            | Purpose and key relationships                                                                                                                                |
| ---------------- | --------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `College__c`     | Custom          | College details; parent of Student through master-detail; has a roll-up summary of student fees.                                                             |
| `Student__c`     | Custom          | Student profile, roll number, department, CGPA, and contact details; child of College; parent of Skill and Application; optional lookup to standard Contact. |
| `Skill__c`       | Custom          | One skill and proficiency record for a student; master-detail child of Student.                                                                              |
| `Company__c`     | Custom          | Employer details and optional lookup to standard Account.                                                                                                    |
| `Job__c`         | Custom          | Job requirements, minimum CGPA, location, type, and status; lookup to Company and optional recruiter Contact; parent of Application.                         |
| `Application__c` | Custom junction | Connects a Student and a Job using two master-detail relationships; stores status, applied date, skill-match percentage, and an optional reviewing User.     |
| `Account`        | Standard        | Optional standard CRM account linked to a custom Company record.                                                                                             |
| `Contact`        | Standard        | Optional contact linked to a Student and/or a Job as recruiter.                                                                                              |
| `User`           | Standard        | Optional reviewer reference on an Application.                                                                                                               |

`Application__c.Company_Name__c` is a formula derived from the job's company. The existing `Job__c.Company__c` lookup plus the four optional lookups bring the model to five lookups and three standard object references. The four fields and updated permission set deployed successfully to the `SkillBridge` org on 6 December 2026 (deploy `0Afak00000vZfyjCAC`), and SOQL queries confirmed all four fields are available. The sample rows queried currently have null values in these optional lookups; link representative Account/Contact records before demonstrating populated relationships.

## Implementation status against the reference

This table is an evidence-based status snapshot, not a claim that every SkillWallet topic is already implemented.

| SkillWallet epic                 | Verified evidence                                                                                                                                                                                                                                                                           | Remaining work before marking complete                                                                                                                                               |
| -------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Data Model and App Configuration | Six custom objects, app, tabs, fields, four master-detail relationships, five lookups, formula, roll-up summary, two Job record types, six page layouts, four compact layouts, active Job Status Path, and Dynamic Forms Job record page are in source and deployed. ERD is included above. | Link representative Account/Contact records and visually verify Path and Lightning page behavior.                                                                                    |
| Multi-tier Security Model        | Six-role hierarchy, six public groups with role memberships, private Company/Job OWD, six criteria-based sharing rules, specialist permission sets, reviewer permission set, and persona PSGs are deployed.                                                                                 | Create the test users, assign approved non-admin profiles/PSGs, and run login-based allow/deny tests. Add region field/rules and approval limits to complete the manager model.      |
| Declarative Automation           | The application record-triggered flow sets default status/date; validation rules cover CGPA, open-job completeness, and match score. Apex service also enforces application rules.                                                                                                          | Add and evidence a screen flow, a scheduled flow/path, approval process, and notifications; document and test the combined flow/trigger order.                                       |
| Apex and Platform Logic          | Trigger delegates to a handler; service classes implement matching and application rules; CMDT controls result cap and minimum match; invocable actions and Queueable score refresh are implemented. Latest synchronous `RunLocalTests`: 27/27 passed, 92% org-wide Apex coverage.          | Add integration callout/mock if explicitly required; capture final test output after remaining deploys. 92% is the current coverage result, not 100%.                                |
| Lightning Web Components and MVC | `skillBridgePlacements` uses Apex, filters job types, displays match/eligibility, supports applications, and includes loading and accessible feedback states. Jest and ESLint passed earlier in this work.                                                                                  | Re-run local checks after final changes and capture the component in Lightning Experience.                                                                                           |
| Reporting and Analytics          | Two custom report types, grouped application/student reports, a student matrix report by department and graduation year, and a two-chart dashboard are deployed.                                                                                                                            | Add a joined report, dashboard filters/KPIs and scheduled subscriptions if required by the assigned rubric; verify the live reports and dashboard with the intended access model.    |
| Data Management                  | Unique External ID fields are deployed on Company and Job. A one-row Company upsert succeeded and was verified by SOQL; a CSV template and CLI/Data Loader guide are included.                                                                                                              | Upsert Jobs with valid Company relationships, add UI duplicate management if required, and retain the Bulk API success/error files with submission evidence.                         |
| Documentation and Demo           | ERD, project documentation, presentation, demo script, source and short edited video exist.                                                                                                                                                                                                 | Update PDF from final Markdown; record a narrated 15–20 minute business demo and upload/link it in SkillWallet. The current clip is about 2 minutes and does not meet that duration. |

## Core implemented behavior

### Skill matching

`SkillMatchingService.evaluate(studentId, jobId)` and `getJobMatches(studentId)` compare the student's related skill records with the comma/semicolon-separated job requirements. Names are normalized case-insensitively and duplicate requirements are removed. The result includes matched and missing skills, a percentage, and CGPA eligibility. The percentage is matched distinct requirements divided by total distinct requirements. There is no 60% skill-match threshold in the current service.

### Application handling

`ApplicationService.applyForJob(studentId, jobId)` checks the supplied records, open-job status, duplicate student/job applications, and minimum CGPA before creating an application with a calculated match percentage. `ApplicationTrigger` sets `Status__c` to `Applied` and `Applied_Date__c` to the current date when those values are blank.

### Lightning app and component

The **Skill Bridge** Lightning app provides object tabs and a **Placements** tab for `skillBridgePlacements`. The component lets a user choose a student, review open-job matches, and apply when eligible. App/component access is granted through `Skill_Bridge_User`; the role hierarchy, persona permission sets, permission-set groups, private Company/Job OWD, and criteria sharing rules provide a deployed least-privilege foundation. Test-user login checks are still needed to verify the model end to end.

### Record types, layouts, and Path

- The Job object has **Internship** and **Professional Role** record types. The `Skill_Bridge_User` permission set makes both record types visible.
- Six page layouts cover College, Student, Skill, Company, Job, and Application records.
- Compact layouts are assigned to Student, Company, Job, and Application records.
- The active **Job Opening Progress** Path follows the Job Status values Draft, Open, and Closed for the Internship record type.
- **Skill Bridge Job Record Page** uses Dynamic Forms and is assigned as the Job object's Lightning record page. Path Settings are enabled; confirm the page and Path visually in Lightning Experience before recording the final demo.

### Reports and dashboard

- **Skill Bridge Application Tracking** uses the Applications report type and displays application number, student, job, status, applied date, and match percentage, grouped by company name.
- **Skill Bridge Student Registration** uses the Students report type and displays student name, roll number, CGPA, email, phone, graduation year, and college, grouped by department.
- **Skill Bridge Student Year Matrix** uses the Students report type and groups student registration counts by department and graduation year.
- **Skill Bridge Placement Dashboard** contains **Applications by Company** and **Student Registrations by Department** charts.

### Data loading

Company and Job each have a unique External ID field for repeatable upsert. A company sample row was successfully upserted using the starter CSV. See [Data Import Guide](Data_Import_Guide.md) for the repeatable procedure. The Data Import Wizard and Data Loader remain operator workflows; the sample import covers the CLI path only.

## Test and deployment evidence

The latest synchronous `RunLocalTests` run completed on 6 December 2026: **27/27 tests passed**, **92% org-wide Apex coverage** (run `707ak00002HYmHs`). An earlier run passed 27/27 at 91% coverage. The three validation-rule tests also passed individually after their rule and test corrections. Earlier reported checks include one passing LWC Jest test and ESLint. Re-run local checks after final deployment so the evidence matches the final commit and target org.

Supporting artifacts: [Security Access Matrix](Security_Access_Matrix.md), [Automation Inventory](Automation_Inventory.md), [Apex/LWC Architecture](Apex_LWC_Architecture.md), [UAT Test Plan](UAT_Test_Plan.md), [Data Import Guide](Data_Import_Guide.md), and [Deployment Evidence](Deployment_Evidence.md). The matrix and inventory explicitly mark incomplete work instead of treating a design document as proof of a deployed feature.

The core metadata, report types, reports, dashboard, four optional lookup fields, Job record types, compact layouts, six page layouts, active Job Path, and Dynamic Forms Job record page were deployed to the `SkillBridge` org. The Job record page is assigned through the `Job__c` object metadata. The permission set was assigned and updated. Read-only SOQL confirmed the four new lookup fields exist, but the sample values queried are null. The active Salesforce user has the Salesforce licence selected for the persona setup, and the org has one Salesforce and four Salesforce Platform licences available in the last licence query. The sample-data seed script required repair in the live org; use it only after checking existing data and required fields.

## Demo outline

1. Open the **Skill Bridge** app and select **Placements**.
2. Choose a student and an open job; explain matched skills, missing skills, match percentage, and CGPA eligibility.
3. Apply for an eligible job and show the created application.
4. Show the application and student-registration reports.
5. Show both dashboard charts and explain what each metric tells a placement manager.
6. Explain the data model, access model, automation, test results, and deployment approach once those features are implemented.

The SkillWallet reference requests a **15–20 minute business demo**. The edited 1:59 video is a short walkthrough, not evidence of that full narrated requirement. Re-record with clear narration and include the additional implemented topics before using it as the final demo.

## Deployment and local checks

The repository includes manifests for core metadata, report types, reports, and the dashboard. Deploy in dependency order and assign `Skill_Bridge_User` after the permission set exists. The current project owner has used:

```powershell
sf project deploy start --manifest manifest/package.xml --target-org SkillBridge
sf project deploy start --manifest manifest/reportTypes.xml --target-org SkillBridge
sf project deploy start --manifest manifest/reports.xml --target-org SkillBridge
sf project deploy start --manifest manifest/dashboard.xml --target-org SkillBridge
sf apex run test --test-level RunLocalTests --code-coverage --synchronous --target-org SkillBridge
```

Local checks available in the repository:

```powershell
npm test
npm run lint
npm run prettier:verify
```

## Submission checklist

- [ ] Add the public GitHub repository link in SkillWallet: <https://github.com/MahbhuSubhani-shaik/Skill-Bridge>.
- [ ] Add a shareable demo URL in SkillWallet; a local file path is not accessible to a mentor.
- [ ] Complete and verify each epic's implementation before marking its task complete in SkillWallet.
- [ ] Attach this document, ERD, security matrix, automation inventory, architecture, test output, deployment evidence, and UAT evidence.
- [ ] Replace the short silent clip with the required narrated 15–20 minute business demo.

## Conclusion

Skill Bridge currently demonstrates its core student-to-job skill matching and application workflow, supported by Apex, an LWC, reports, a dashboard, and passing test results supplied by the project owner. It is a strong core project, but the SkillWallet reference includes additional data-model, security, automation, platform-development, analytics, documentation, and demo requirements. The status table above identifies these gaps so the submission can be completed honestly and verified against the Developer Edition org.
