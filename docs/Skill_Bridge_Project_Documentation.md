# Skill Bridge

## Student Skill-Gap Analysis and Placement Management System

| Project detail     | Value                                              |
| ------------------ | -------------------------------------------------- |
| Platform           | Salesforce Developer Edition                       |
| Project type       | Salesforce Platform Developer I individual project |
| Documentation date | 5 December 2026                                    |

## Project overview

Skill Bridge is a Salesforce application for maintaining college and student records, recording student skills, managing job opportunities, and tracking applications. Its placement component compares each student's recorded skills with job requirements, calculates a match percentage, and checks the student's CGPA against the job requirement.

The project uses custom Salesforce objects, Apex services, a before-insert trigger, a Lightning Web Component, reports, a dashboard, and a permission set.

## Objectives and features

- Maintain colleges, students, skills, companies, jobs, and applications.
- Compare job-required skills with the student's related skill records without case sensitivity.
- Calculate a percentage from the number of distinct required skills matched.
- Check CGPA eligibility against the job's minimum CGPA.
- Create applications while rejecting missing IDs, nonexistent student/job records, closed jobs, low-CGPA applicants, and duplicate student/job applications.
- Default new application status to `Applied` and applied date to the current date when those values are blank.
- Review application and student-registration activity in Salesforce reports and a dashboard.

## Salesforce data model

| Object      | Purpose and key relationships                                                                                                           |
| ----------- | --------------------------------------------------------------------------------------------------------------------------------------- |
| College     | College details and a roll-up summary of student fees. Parent of Student through a master-detail relationship.                          |
| Student     | Student profile, roll number, department, CGPA, and contact details. Has related Skill and Application records.                         |
| Skill       | A student's individual skill record, linked to Student through master-detail.                                                           |
| Company     | Employer details. Jobs reference a Company through a lookup relationship.                                                               |
| Job         | Job requirements, minimum CGPA, location, type, and status. Has related Application records.                                            |
| Application | Connects a Student and a Job; stores status, applied date, and skill-match percentage. Student and Job are master-detail relationships. |

The `Application__c.Company_Name__c` field is a formula derived from the related job's company. Set the company on the Job record to populate the report value.

## Apex services and automation

### SkillMatchingService

The public entry points are `evaluate(studentId, jobId)` and `getJobMatches(studentId)`. The service reads the student's related `Skill__c` records and parses the job's `Required_Skills__c` text using commas and semicolons. It normalizes names without case sensitivity, removes duplicate requirements, and returns a `SkillMatchResult` containing matched and missing skills, match percentage, company and job details, and CGPA eligibility.

The percentage is calculated as matched distinct required skills divided by total distinct required skills, multiplied by 100. For example, matching three of four required skills gives 75%. There is no 60% skill-match threshold in the current service. `evaluate` reports CGPA eligibility; `getJobMatches` also marks jobs the student has already applied for.

### ApplicationService

`applyForJob(studentId, jobId)` validates the IDs, student, job status, duplicate applications, and minimum CGPA. It evaluates the match and creates an Application with the calculated match percentage. The method returns the created `Application__c` record.

### ApplicationTrigger

The active `ApplicationTrigger` runs before insert. If the incoming fields are blank, it sets `Status__c` to `Applied` and `Applied_Date__c` to the current date.

## Lightning app

The **Skill Bridge** Lightning app includes object tabs and a **Placements** tab for the `skillBridgePlacements` Lightning Web Component. The component lets a user choose a student and review open-job matches and apply when eligible. Access is provided by the `Skill_Bridge_User` permission set.

## Reports and dashboard

### Skill Bridge Application Tracking

This report uses the custom Applications report type. It displays application number, student, job, status, applied date, and match percentage. It is grouped by **Company Name**, which is derived from the job's company.

### Skill Bridge Student Registration

This report uses the custom Students report type. It displays student name, roll number, CGPA, email, phone, graduation year, and college. It is grouped by **Department**.

### Skill Bridge Placement Dashboard

The dashboard contains two chart components:

- **Applications by Company**, based on the application-tracking report and grouped by company name.
- **Student Registrations by Department**, based on the student-registration report and grouped by department.

## Testing and validation

The latest reported Salesforce `RunLocalTests` execution ran **18 tests; all 18 passed**, with **91% org-wide Apex coverage**. The project also passed its local Lightning Web Component Jest test (**1 test passed**), ESLint, and Prettier checks.

The live report was verified with a successful Asha Rao application for Junior Software Developer at Bridge Labs and a 100% match. The application report also showed match scores of 75% and 0% for other records; a 0% score is a valid result when there is no skill overlap.

## End-to-end demonstration

1. Open the **Skill Bridge** app and select **Placements**.
2. Choose a student and an open job to review matched skills, missing skills, match percentage, and CGPA eligibility.
3. Apply for an eligible job.
4. Open **Applications** and confirm the status and applied date.
5. Open **Skill Bridge Application Tracking**, **Skill Bridge Student Registration**, and **Skill Bridge Placement Dashboard** to review the reports and charts.

## Deployment and local checks

Deploy core metadata, report types, reports, and dashboard in sequence using `manifest/package.xml`, `manifest/reportTypes.xml`, `manifest/reports.xml`, and `manifest/dashboard.xml`. Assign `Skill_Bridge_User`, run `scripts/apex/seed_demo_data.apex` to create or reuse sample records, and run Salesforce tests with:

```powershell
sf apex run test --test-level RunLocalTests --code-coverage --synchronous --target-org SkillBridge
```

Local checks:

```powershell
npm test
npm run lint
npm run prettier:verify
```

## Conclusion

Skill Bridge demonstrates a Salesforce data model, reusable Apex matching and application logic, application defaults, Lightning user experience, reporting, and dashboarding. The current implementation and test results support the documented core workflow. Future work could add guided flows, richer placement analytics, and validation rules for production use.
