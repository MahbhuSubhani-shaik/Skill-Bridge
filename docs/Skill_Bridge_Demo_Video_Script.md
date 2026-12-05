# Skill Bridge Demo Video Script

**Target length:** 90–120 seconds  
**Format:** screen recording with spoken explanation  
**Repository:** https://github.com/MahbhuSubhani-shaik/Skill-Bridge

## Before recording

- Open the Salesforce org and the **Skill Bridge** app. Close unrelated browser tabs and hide personal information.
- Use a clear browser zoom and full-screen window so the Salesforce labels are readable.
- Start screen recording with microphone audio. On Windows, Xbox Game Bar can start/stop with **Win+Alt+R**; check the microphone in **Win+G** first.
- Do not submit a duplicate application. Asha Rao already has an application for Junior Software Developer.

## Walkthrough and narration

### 1. Introduction — 0:00–0:10

**Show:** Salesforce app and the Skill Bridge name.

**Say:** “This is Skill Bridge, a Salesforce application for student skill-gap analysis and placement tracking.”

### 2. Placement matching — 0:10–0:35

**Show:** Open the **Placements** tab. Select **Ravi Dev** and **Web Development Intern** if that pair is still available to apply for.

**Say:** “The placement screen compares a student’s recorded skills with the job’s required skills. Ravi has HTML, and this job requires HTML, JavaScript, and CSS, so the match is one out of three, or about 33%. Ravi’s CGPA is 6.5, which meets the job’s 6.0 minimum.”

The current service uses CGPA and prior-application status for eligibility; the skill-match percentage is shown as guidance. Do not describe a 60% minimum match rule—the project does not implement one.

### 3. Submit and verify an application — 0:35–0:55

**Show:** Click **Apply** once. Open the new Application record or the **Applications** tab.

**Say:** “When I apply, Skill Bridge creates an application with the calculated match percentage. The trigger fills the status as Applied and sets the applied date.”

If Ravi has already applied to this job, do not submit again. Show the existing application or choose another eligible student/job pair marked as not yet applied.

### 4. Reports and dashboard — 0:55–1:15

**Show:** Open **Skill Bridge Application Tracking**, then the **Skill Bridge Placement Dashboard**. Briefly show both charts: **Applications by Company** and **Student Registrations by Department**.

**Say:** “The reports track applications and student registrations. The dashboard summarizes application counts by company and student registrations by department.”

### 5. Technical summary — 1:15–1:35

**Show:** Optionally show the GitHub repository or the project documentation PDF.

**Say:** “The project uses custom Salesforce objects, Apex services for matching and application validation, an application trigger, and a Lightning Web Component. The latest full Salesforce test run passed all 18 tests, with 91% org-wide Apex coverage.”

### 6. Closing — 1:35–1:40

**Say:** “This completes the Skill Bridge demonstration. The source code and project documentation are in the public GitHub repository linked in the submission.”

## Submission files

Keep these deliverables together in the public GitHub repository or the project location specified by your Skill Wallet workspace:

- Salesforce source code (already in the repository)
- Accurate project documentation PDF
- Project presentation PowerPoint
- Recorded MP4 walkthrough
- GitHub repository link in the Skill Wallet project submission

SmartBridge program guidance asks students to upload project files, code, documentation, presentation, and a live video explanation to the team leader’s public GitHub repository, then share that link with the SPOC. Follow any additional instructions shown in your assigned Skill Wallet workspace.
