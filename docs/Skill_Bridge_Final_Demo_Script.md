# Skill Bridge final demo recording script

**Target runtime:** 15–18 minutes. Speak at a steady pace and pause while each screen loads. This script describes the implementation verified on 6 December 2026; it deliberately calls out features that still need setup instead of claiming they are live.

## Recording checklist

- Use the Skill Bridge Developer Edition org, not personal records. Close unrelated tabs and hide email addresses/usernames.
- Prepare one student with known skills, one eligible open job, one ineligible job, and one existing application. Confirm there is one new eligible pair before recording.
- Open the application and student reports, dashboard, Job record page, Flow Builder, Apex class list, and project repo before starting.
- Start microphone recording and do a short audio check. Record a single sample playback and confirm narration is audible.
- Do not expose org credentials, access tokens, or private student contact information.

## 0:00–1:30 — Introduction and business problem

**Show:** Skill Bridge app home or the Placements tab.

**Say:** “Hello, this is Skill Bridge, a Salesforce student skill-gap analysis and placement management system. Colleges and placement teams often track students, skills, vacancies, and applications in separate spreadsheets and messages. That makes it harder to compare skills consistently, prevent duplicate applications, keep application dates current, and report progress by company or department. Skill Bridge puts those records into one Salesforce workspace and calculates how well a student's recorded skills match an open job. I’ll show the data model, matching and application flow, reports, deployment evidence, and the remaining acceptance checks.”

## 1:30–3:00 — Personas and org setup

**Show:** Project documentation persona table and Salesforce Setup licence counts (hide user email addresses).

**Say:** “The project defines a coordinator, placement manager, regional manager, read-only reviewer, executive approver, student specialist, and employer specialist. Developer Edition licence limits mean the manager roles are intended to be demonstrated by Test User A with role and permission changes; Test Users B and C are intended to be Salesforce Platform specialists. In this org the project permission set is assigned to the owner. The separate test users and the full multi-tier role/sharing setup are still acceptance work, so I will not claim those personas are already verified.”

## 3:00–4:45 — Data model and app configuration

**Show:** ERD in `Skill_Bridge_Project_Documentation.md`, then the Skill Bridge tabs; open a Job record.

**Say:** “The core model has six custom objects: College, Student, Skill, Company, Job, and Application. Application is the junction between Student and Job. College-to-Student, Student-to-Skill, Student-to-Application, and Job-to-Application are master-detail relationships. The model also uses lookups to standard Account, Contact, and User records. We have job record types, page and compact layouts, a Job Status Path, and a Dynamic Forms Job record page. The app organizes the daily placement work under one navigation.”

**Show:** Job record type, Path, and Dynamic Forms layout in Lightning.

**Say:** “The Path tracks a Job from Draft to Open to Closed. The page highlights the important job details and actions. This section should be recorded in Lightning so the reviewer can see the assigned page and active Path, not just the metadata files.”

## 4:45–6:15 — Clean data and upsert

**Show:** `docs/Data_Import_Guide.md`, the Company CSV template, then a SOQL query of `Integration_Key__c`.

**Say:** “Company and Job have unique External ID keys for repeatable upsert. I loaded a one-row Company CSV through Bulk API and verified the inserted row by querying its key. The guide also documents Data Loader and import hygiene: back up first, normalize restricted picklists, remove duplicate keys, and inspect success and failure files. Matching and duplicate rules remain to be configured, so the upsert key is the current duplicate protection for these two objects.”

## 6:15–8:00 — Declarative automation

**Show:** The Application record-triggered Flow in Flow Builder, then validation rules.

**Say:** “When an Application is created, the before-save flow supplies Applied status and today’s date only when those values are blank. Validation rules keep CGPA and match values in range and prevent an Open job without its company and required skills. The trigger handler provides a fallback for defaults if the flow did not set them. We tested those rules and the trigger fallback. A Screen Flow, Scheduled Flow, Scheduled Path, approval process, and notification configuration are not in the deployed solution yet; these must be completed before the declarative automation epic can be marked fully done.”

## 8:00–10:30 — Apex and platform logic

**Show:** `ApplicationService`, `SkillMatchingService`, `ApplicationTrigger`, `ApplicationTriggerHandler`, the custom metadata record, invocable action, and Queueable class.

**Say:** “The LWC calls Apex services rather than embedding business rules in the UI. SkillMatchingService normalizes required and recorded skills, deduplicates requirements, calculates a match percentage, and checks CGPA eligibility. ApplicationService rejects invalid IDs, closed jobs, below-threshold CGPA, and duplicate applications before it inserts the application. The trigger is thin and delegates to a handler. A Custom Metadata policy stores the job result cap and minimum match setting. Invocable actions expose submission and score refresh to Flow, and the Queueable recalculates missing scores asynchronously.”

**Show:** `docs/Deployment_Evidence.md` test summary.

**Say:** “The latest synchronous Apex run passed 27 of 27 local tests, with 91 percent org-wide Apex coverage. The manifest deployment also succeeded with 94 of 94 metadata components and 25 deployment tests passing. This is strong test coverage, but it is not 100 percent code coverage and does not replace live user acceptance.”

## 10:30–12:30 — Placement component

**Show:** Placements tab; select a student; show the job-type filter, matched/missing skills, match percentage, CGPA eligibility, no-result/loading behavior, then submit only if the selected pair is new and eligible.

**Say:** “The placement component reads live Salesforce students, skills, and open jobs. It lets the user filter by job type, see matched and missing skills, and understand CGPA eligibility before applying. It shows loading and empty states, reports errors accessibly, and refreshes its data after a successful application. The server-side service remains the source of truth for eligibility and duplicate prevention. Here I’m applying only to a pair that has not been submitted before.”

## 12:30–14:00 — Reports and dashboard

**Show:** Skill Bridge Application Tracking, Skill Bridge Student Registration, then the two-chart Placement Dashboard.

**Say:** “The application report groups applications by company and includes student, job, status, applied date, and match score. The student report groups registrations by department, and a matrix report compares registration counts by department and graduation year. The dashboard summarizes application counts by company and student registrations by department. These reports and charts are useful for the current demo data. A joined report, dashboard filters/KPIs, and scheduled report subscriptions still need to be added if required by the assigned SkillWallet rubric.”

## 14:00–15:30 — Security and UAT status

**Show:** Security access matrix and UAT checklist.

**Say:** “Student, Skill, and Application use Controlled by Parent sharing. Company and Job use private organization-wide defaults with criteria-based access for the deployed project groups. The role hierarchy and coordinator, student specialist, employer specialist, and reviewer permission sets are deployed. I still need to assign approved test users to non-admin profiles and permission sets, then verify both allowed and denied access for each persona. Region-specific access and approval limits also remain to be configured.”

## 15:30–16:30 — Repository, deployment, and close

**Show:** Public GitHub repository, then deployment evidence and the generated accurate PDF.

**Say:** “The source, Salesforce metadata, import guide, security matrix, automation inventory, architecture, UAT plan, and deployment evidence are in the public GitHub repository. The project was deployed using Salesforce CLI and tested in the SkillBridge org. To finish evaluation, I still need to complete the listed security, automation, analytics, and persona UAT items, attach this narrated demo link in SkillWallet, and mark each epic complete only after its evidence is attached. Thank you for reviewing Skill Bridge.”

This script currently runs about 16 minutes when spoken with the screen pauses. Do not remove the stated gaps until the corresponding org configuration and evidence have been completed.
