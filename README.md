# Skill Bridge

Skill Bridge is a Salesforce student skill-gap analysis and placement management system. It manages colleges, students, skills, companies, jobs, and applications. The matching service compares comma- or semicolon-separated job requirements with a student's skills, calculates a match percentage, and checks the minimum CGPA. The application service prevents duplicate applications and rejects students who do not meet the academic requirement. A before-insert trigger supplies the default application status and applied date.

## Features

- Salesforce custom objects for College, Student, Skill, Company, Job, and Application.
- A College roll-up summary of student fees.
- A Lightning component that compares a selected student's skills with open jobs and submits eligible applications.
- Apex services for normalized skill matching, match percentages, CGPA eligibility, and application validation.
- An Apex trigger that fills in application status and date when they are blank.
- Apex unit tests for matching, eligibility, duplicate and invalid applications, closed jobs, and trigger defaults.
- Two report definitions and a dashboard for application and student-registration tracking.
- A permission set granting the app's object, field, tab, and Apex access.

## Setup

1. Install Salesforce CLI and authorize a Salesforce development org with `sf org login web --alias SkillBridge`.
2. Deploy core metadata with `sf project deploy start --manifest manifest/package.xml --target-org SkillBridge` and wait for success.
3. Deploy the custom report types with `sf project deploy start --manifest manifest/reportTypes.xml --target-org SkillBridge` and wait for success.
4. Deploy the reports with `sf project deploy start --manifest manifest/reports.xml --target-org SkillBridge` and wait for success.
5. Deploy the dashboard with `sf project deploy start --manifest manifest/dashboard.xml --target-org SkillBridge`.
6. Assign the permission set with `sf org assign permset --name Skill_Bridge_User --target-org SkillBridge`. Open the **Skill Bridge** app from the App Launcher and use its **Placements** tab.
7. Load sample records with `sf apex run --file scripts/apex/seed_demo_data.apex --target-org SkillBridge`.
8. Run Apex tests with `sf apex run test --test-level RunLocalTests --code-coverage --synchronous --target-org SkillBridge`.

Use npm install and npm run test:unit for Lightning Web Component Jest tests. Run npm run lint and npm run prettier:verify for local checks. Apex tests require an authenticated Salesforce org.

## Data model

- College to Students (master-detail); the College roll-up sums Student_Fee__c.
- Student to Skills and Applications (master-detail).
- Jobs reference Companies with a lookup relationship.
- Job to Applications (master-detail).

## Submission assets

- [Accurate project documentation (PDF)](docs/Skill_Bridge_Project_Documentation_Accurate.pdf)
- [Project presentation (PowerPoint)](docs/Skill_Bridge_Project_Presentation.pptx)
- [Demo video recording script](docs/Skill_Bridge_Demo_Video_Script.md)

The source includes the Salesforce app, object and field metadata, Apex classes and tests, an application trigger, tabs, reports, dashboard, permission set, demo data script, and the placement-match Lightning component. The latest verified Salesforce org run passed all 18 tests with 91% org-wide Apex coverage.

## Short project description

Skill Bridge - Student Skill-Gap Analysis and Placement Management System. A Salesforce application that compares student skills with job requirements, checks CGPA eligibility, manages applications, and tracks placement activity.
