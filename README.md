# Skill Bridge

Skill Bridge is a Salesforce student skill-gap analysis and placement management system. It manages colleges, students, skills, companies, jobs, and applications. The matching service compares comma- or semicolon-separated job requirements with a student's skills, calculates a match percentage, and checks the minimum CGPA. The application service prevents duplicate applications and rejects students who do not meet the academic requirement. A before-insert trigger supplies the default application status and applied date.

## Features

- Salesforce custom objects for College, Student, Skill, Company, Job, and Application.
- A College roll-up summary of student fees.
- A Lightning component that compares a selected student's skills with open jobs and submits eligible applications.
- Apex services for normalized skill matching, match percentages, CGPA eligibility, and application validation.
- An Apex trigger that fills in application status and date when they are blank.
- Apex unit tests for matching, eligibility, duplicate and invalid applications, closed jobs, and trigger defaults.
- Three reports, including a student matrix report, and a dashboard for placement activity.
- Role hierarchy, persona permission sets and groups, private Company/Job sharing defaults, and criteria-based sharing rules.

## Setup

1. Install Salesforce CLI.
2. Authorize your Salesforce development org with `sf org login web --alias SkillBridge`.
3. Deploy the complete package with `sf project deploy start --manifest manifest/package.xml --target-org SkillBridge --test-level RunLocalTests` and wait for success. This manifest includes report types, reports, and the dashboard.
4. Assign the base permission set with `sf org assign permset --name Skill_Bridge_User --target-org SkillBridge`. Open **Skill Bridge** from the App Launcher and select its **Placements** tab.
5. Run synchronous Apex tests with `sf apex run test --test-level RunLocalTests --code-coverage --synchronous --target-org SkillBridge`.

The demo-data seed script is intended for a clean development org. Check for existing records and required fields before running it; repeated runs can fail on unique roll numbers or insert duplicates.

Use npm install and npm run test:unit for Lightning Web Component Jest tests. Run npm run lint and npm run prettier:verify for local checks. Apex tests require an authenticated Salesforce org.

## Data model

- College to Students (master-detail); the College roll-up sums Student_Fee__c.
- Student to Skills and Applications (master-detail).
- Jobs reference Companies with a lookup relationship.
- Job to Applications (master-detail).

## Submission assets

- [Accurate project documentation (PDF)](docs/Skill_Bridge_Project_Documentation_Accurate.pdf)
- [Project presentation (PowerPoint)](docs/Skill_Bridge_Project_Presentation.pptx)
- [15-minute final demo script](docs/Skill_Bridge_Final_Demo_Script.md)

The source includes the Salesforce app, data model, Apex classes and tests, flows, role-based security metadata, reports, dashboard, demo data script, and placement-match Lightning component. Latest verification: complete deployment succeeded with 129/129 components and 25/25 deployment tests; a synchronous local Apex run passed 27/27 tests with 92% org-wide coverage. See [deployment evidence](docs/Deployment_Evidence.md) for deployment IDs and earlier runs.

## Short project description

Skill Bridge - Student Skill-Gap Analysis and Placement Management System. A Salesforce application that compares student skills with job requirements, checks CGPA eligibility, manages applications, and tracks placement activity.
