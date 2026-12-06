# Skill Bridge security access matrix

## Current deployed baseline

`Skill_Bridge_User` is assigned to the project owner. It grants read/create/edit on College, Student, Skill, Company, Job, and Application; no delete; read-only Account and Contact; selected field permissions; the Skill Bridge app and tabs; Job record types; and Apex class access. OWD for Student, Skill, and Application is Controlled by Parent. Four project roles, four empty public-group definitions, and the Skill_Bridge_Placement_Core permission-set group are deployed. Skill_Bridge_Reviewer and the Skill_Bridge_Read_Only group are also deployed. Test users, group membership, role-specific permission sets, sharing rules, and read-only access verification remain incomplete. A Salesforce Platform licence does not itself enforce object-level restrictions; access comes from the assigned profile, permission sets, and sharing model.

## Target least-privilege matrix

| Persona                                       | License             | Read                                      | Create/Edit                                     | Delete | Additional controls                                                  | Current state                                                                                             |
| --------------------------------------------- | ------------------- | ----------------------------------------- | ----------------------------------------------- | ------ | -------------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------- |
| Placement coordinator                         | Salesforce          | All project objects and placement reports | Students, skills, companies, jobs, applications | No     | `Skill_Bridge_User`; coordinator role                                | Project coordinator role exists; user assignment and field-level review remain.                           |
| Placement manager (Test User A)               | Salesforce          | All placement records                     | Review/update application status                | No     | Manager role, approval limit, manager group                          | Manager role exists; user assignment and approval process are not configured.                             |
| Regional manager (Test User A, role switch)   | Salesforce          | Region's records plus team roll-up        | Review records in assigned region               | No     | Regional role and group; criteria sharing                            | Regional role and empty group exist; region field, membership, sharing rules, and user assignment remain. |
| Read-only reviewer                            | Salesforce Platform | Project records and reports               | None                                            | No     | `Skill_Bridge_Reviewer` permission set; `Skill_Bridge_Read_Only` PSG | Permission set/group deployed; no user assigned or access test captured.                                  |
| Executive approver (Test User A, role switch) | Salesforce          | All placement records and dashboard       | Approval decision only                          | No     | Executive role; escalated approval step                              | Executive role exists; user assignment and approval step remain.                                          |
| Student/college specialist (Test User B)      | Salesforce Platform | College, Student, Skill; open jobs        | College, Student, Skill                         | No     | Specialist permission set; restricted fields                         | User and specialist access not configured.                                                                |
| Employer/job specialist (Test User C)         | Salesforce Platform | Company, Job; application summaries       | Company, Job                                    | No     | Specialist permission set; restricted fields                         | User and specialist access not configured.                                                                |

## Security implementation checklist

- [ ] Create Test Users A/B/C only after confirming available licences and approved email addresses; assign Salesforce to A and Salesforce Platform to B/C.
- [ ] Assign non-admin profiles, then only the permission sets/permission-set groups required by each persona.
- [ ] Keep the existing Controlled by Parent access for Student, Skill, and Application. Review Company and Job OWD before changing their current sharing model.
- [ ] Create roles for executive approver, placement manager, and regional placement manager in that hierarchy order.
- [ ] Create public groups for placement coordinators, regional team, and reviewers; add the designated test users.
- [ ] Add criteria-based sharing rules for the selected regional field and share open job postings with the appropriate specialist group.
- [ ] Configure field-level security for personal contact details, match score, approval notes, and integration keys.
- [ ] Verify each persona with **Login As** or a separate browser session and record positive and negative access tests.

Do not mark the multi-tier security epic complete until the unchecked items are deployed and the persona access tests are captured.
