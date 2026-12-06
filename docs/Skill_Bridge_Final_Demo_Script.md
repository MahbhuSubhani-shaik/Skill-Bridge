# Skill Bridge 15-minute demo script

Read the spoken paragraphs while showing the listed screen. The timings include short pauses for navigation and loading. Speak slowly and let the reviewer see each screen. Use demo records only and hide student email, phone, and account details.

## Before recording

- Open the Skill Bridge Salesforce app, Placements tab, one demo Student, one Open Job, Application Tracking report, Student Registration report, Student Year Matrix report, Placement Dashboard, this repository, and deployment evidence.
- Confirm the demo student has at least one skill that matches the chosen job. Check that the student/job pair does not already have an Application if you plan to submit one.
- Close unrelated browser tabs and turn on Do Not Disturb. Do a short audio recording and play it back before starting.
- Do not show passwords, tokens, private student contact information, or another person's email address.

## 0:00-1:00 | Introduction

**Show:** Skill Bridge app home or Placements tab.

**Say:**

"Hello, my project is Skill Bridge, a student skill matching and placement tracking application built on Salesforce. Colleges and placement teams often manage student skills, employer vacancies, and applications in separate spreadsheets. That makes it difficult to compare students consistently, understand who qualifies for a role, and keep application information current. Skill Bridge brings those records into one workspace. It compares a student's recorded skills with a job's requirements, checks the job's minimum CGPA, and gives placement staff reports for reviewing activity. I will walk through the data model, a job and student example, matching and application behavior, the reports and dashboard, security design, and deployment evidence. I will also be clear about the items that still need user acceptance work."

## 1:00-2:30 | Problem and workflow

**Show:** The project presentation or the overview section of the documentation.

**Say:**

"The main users are placement coordinators, college and student specialists, employer and job specialists, managers, and reviewers. The basic workflow starts with a college and its students. Student skill records describe what each student knows. Employers and their jobs describe the roles available and the skills required. The placement page compares one student with open roles. When the student meets the academic eligibility rule, the user can submit an application. The application then appears in Salesforce with a status, applied date, and match percentage. Placement staff can review individual records and use reports to understand activity across companies and departments."

"This is a project demonstration with sample records. It is not connected to an external employer system, and the dashboard numbers depend on the records currently in this development org."

## 2:30-4:00 | Data model and app

**Show:** ERD, then the Skill Bridge app navigation.

**Say:**

"The core data model has six custom objects: College, Student, Skill, Company, Job, and Application. A college can have many students. A student can have multiple skill records and applications. A job belongs to a company, and applications connect students to jobs. College, Student, Skill, and Application use master-detail relationships in the areas that need parent-controlled ownership and roll-up behavior. Company and Job use a lookup relationship so a job can refer to its employer."

"The Salesforce app groups the project tabs in one place. The Job object includes Internship and Professional Role record types, page layouts, compact layouts, and a Path that follows Draft, Open, and Closed. The Job record page uses Dynamic Forms to highlight important fields. I will show the live records and Path next."

## 4:00-5:30 | Student and job records

**Show:** A demo Student record, then an Open Job record and its Path.

**Say:**

"This student record contains academic and placement information such as the college, department, CGPA, and graduation year. Skill records are related to the student, so the matching service can compare the student's skills with a job's requirements. I am keeping personal contact fields off screen for privacy."

"This job is open and belongs to a company. It includes required skills and a minimum CGPA. The Path gives staff a visible way to follow the job from draft through open and closed. A validation rule requires the company and required skills before a job can be opened. The rule helps avoid publishing a vacancy that the matching page cannot evaluate properly."

## 5:30-8:30 | Skill matching page

**Show:** Placements tab. Select a demo student and an Open Job. Pause while results load. Point out matched and missing skills, percentage, and CGPA eligibility.

**Say:**

"The Placements page is the main working view for comparing a student with open jobs. I select a student here. The page loads available open roles and evaluates the student's related skills against the job's required skills. The matching logic normalizes skill names so that differences in capitalization do not create false mismatches, and it ignores repeated skill requirements."

"For this example, the page shows the skills that match and the skills the student still needs. The percentage is calculated from the distinct required skills: matched skills divided by total required skills. The page also checks whether the student's CGPA meets the minimum required for the job. These are separate pieces of information. A high skill percentage does not make a student eligible if the CGPA requirement is not met."

"I can use the job type filter to narrow the list. If there are no suitable records, the component shows an empty state. While information is loading, it shows a loading state; if a server request fails, the page displays an error message. These states help the user understand what the page is doing."

"For this selected pair, the student meets the CGPA requirement and has the skills shown here. I will submit only if this pair has no existing application. The page sends the request to Apex, where the application service checks the records again before creating an application. The browser display is helpful, but the server-side service makes the final eligibility decision."

## 8:30-10:00 | Application and validation

**Show:** The newly created Application if you submitted one; otherwise use an existing demo application. Show student, job, status, date, and match percentage.

**Say:**

"The Application record connects the student and the job. Its status is Applied, the applied date is populated, and the skill match percentage records the result used for the submission. A before-save record-triggered flow supplies the default status and date when those fields are blank. A trigger handler provides a fallback for default values."

"The application service rejects a duplicate student and job pair through the application workflow, rejects applications to closed jobs, and checks the minimum CGPA. Validation rules also keep student CGPA, job minimum CGPA, and application match percentages within their expected ranges. I will not create a second application just to demonstrate an error, because this org contains real demo records and the duplicate check is part of the behavior we want to preserve."

## 10:00-11:30 | Apex and tests

**Show:** Apex class list or the architecture document, then deployment evidence.

**Say:**

"The Lightning component calls Apex services. SkillMatchingService calculates matches and eligibility. ApplicationService validates and creates applications. The trigger delegates work to a handler instead of holding all of the logic inside the trigger itself. Custom Metadata stores matching policy settings. Invocable Apex actions make application submission and score refresh available to Flow, and a Queueable class can refresh missing scores asynchronously."

"The latest synchronous Apex test run passed 27 out of 27 tests and reported 92 percent org-wide Apex coverage. The full project deployment also succeeded with 129 out of 129 components and 25 out of 25 deployment tests passing. The LWC Jest test, ESLint, and Prettier checks also passed. These results show the automated checks passed; they do not replace testing with separate user accounts in Salesforce."

## 11:30-13:30 | Reports and dashboard

**Show:** Application Tracking, Student Registration, Student Year Matrix, then the Placement Dashboard.

**Say:**

"The Application Tracking report groups application records by company and shows the student, job, status, applied date, and skill match percentage. It helps a placement coordinator review which companies have applications and inspect the detail rows behind the totals."

"The Student Registration report groups students by department. The Student Year Matrix report compares registration counts across department and graduation year. A matrix report is useful when a reviewer wants to compare two groupings at the same time."

"The Placement Dashboard has two charts. Applications by Company summarizes application counts, and Student Registrations by Department summarizes student counts. The figures are based on the demo records in this org, so they are examples of how the dashboard works, not business-wide placement statistics. A joined report, dashboard filters, additional KPI components, and scheduled report subscriptions have not been verified as part of this deployment."

## 13:30-14:30 | Security and remaining user checks

**Show:** Security access matrix and role hierarchy metadata or Salesforce Setup if available.

**Say:**

"The project includes a six-role hierarchy, public groups, persona permission sets and permission-set groups. Company and Job use private organization-wide defaults with criteria-based sharing for the project groups. Student, Skill, and Application use Controlled by Parent. Student and employer specialist permissions restrict access to selected fields."

"The permission sets, roles, and sharing metadata are deployed, but I have not completed login-based access checks with separate test users. I still need approved test accounts, non-admin profile assignments, and positive and negative access checks before claiming the security model is fully verified. Region-based rules and approval limits are also not complete."

## 14:30-15:00 | Close

**Show:** GitHub repository and deployment evidence page.

**Say:**

"The source, Salesforce metadata, documentation, data import guide, security matrix, test plan, and deployment evidence are available in the public GitHub repository. Skill Bridge demonstrates the core flow from student skills and open jobs to application tracking and reporting. Some advanced automation, analytics, and user access checks remain. I will attach the narrated demo and the project evidence in SkillWallet, and I will mark each rubric item complete only when its evidence has been checked. Thank you for watching."

## After recording

Watch the saved MP4 once. Check that the narration is audible, no private information is visible, and the report and dashboard pages load in the recording. If the video is shorter than 15 minutes, slow down and leave time for the reviewer to see each screen; do not pad it with silent footage. Upload the MP4 to the SkillWallet project submission and include the GitHub repository link: https://github.com/MahbhuSubhani-shaik/Skill-Bridge.
