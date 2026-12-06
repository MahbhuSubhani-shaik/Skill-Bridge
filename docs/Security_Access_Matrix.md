# Skill Bridge security access matrix

## Current deployed baseline

`Skill_Bridge_User` is assigned to the project owner. It grants read/create/edit on College, Student, Skill, Company, Job, and Application; no delete; read-only Account and Contact; selected field permissions; the Skill Bridge app and tabs; Job record types; and Apex class access. OWD for Student, Skill, and Application is Controlled by Parent. Six project roles, six public groups, and role-based group membership are deployed. Company and Job OWD are Private; criteria rules share companies by supported Industry value and jobs by lifecycle status. Student, Skill, and Application remain Controlled by Parent. The coordinator, student specialist, employer specialist, manager, and reviewer permission sets/groups are deployed with persona-specific FLS. Test users, assignments, and login-based access verification remain incomplete. A Salesforce Platform licence does not itself enforce object-level restrictions; access comes from the assigned profile, permission sets, and sharing model.

## Target least-privilege matrix

| Persona                                       | License             | Read                                      | Create/Edit                                     | Delete | Additional controls                                                  | Current state                                                                                               |
| --------------------------------------------- | ------------------- | ----------------------------------------- | ----------------------------------------------- | ------ | -------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------- |
| Placement coordinator                         | Salesforce          | All project objects and placement reports | Students, skills, companies, jobs, applications | No     | `Skill_Bridge_User`; coordinator role                                | Project coordinator role exists; user assignment and field-level review remain.                             |
| Placement manager (Test User A)               | Salesforce          | All placement records                     | Review/update application status                | No     | Manager role, approval limit, manager group                          | Manager role exists; user assignment and approval process are not configured.                               |
| Regional manager (Test User A, role switch)   | Salesforce          | Region's records plus team roll-up        | Review records in assigned region               | No     | Regional role and group; criteria sharing                            | Regional role and group membership exist; region field, regional sharing rules, and user assignment remain. |
| Read-only reviewer                            | Salesforce Platform | Project records and reports               | None                                            | No     | `Skill_Bridge_Reviewer` permission set; `Skill_Bridge_Read_Only` PSG | Permission set/group deployed; no user assigned or access test captured.                                    |
| Executive approver (Test User A, role switch) | Salesforce          | All placement records and dashboard       | Approval decision only                          | No     | Executive role; escalated approval step                              | Executive role exists; user assignment and approval step remain.                                            |
| Student/college specialist (Test User B)      | Salesforce Platform | College, Student, Skill; open jobs        | College, Student, Skill                         | No     | Specialist permission set; restricted fields                         | Specialist permission set and PSG deployed; no test user assigned or access test captured.                  |
| Employer/job specialist (Test User C)         | Salesforce Platform | Company, Job; application summaries       | Company, Job                                    | No     | Specialist permission set; restricted fields                         | Specialist permission set and PSG deployed; no test user assigned or access test captured.                  |

## Security implementation checklist

- [ ] Create Test Users A/B/C only after confirming available licences and approved email addresses; assign Salesforce to A and Salesforce Platform to B/C.
- [ ] Assign non-admin profiles, then only the permission sets/permission-set groups required by each persona.
- [x] Student, Skill, and Application use Controlled by Parent. Company and Job OWD are Private with criteria-based sharing rules.
- [x] Deploy executive, regional manager, placement manager, coordinator, student specialist, and employer specialist roles in hierarchy order.
- [x] Deploy the public groups and add role groups through `scripts/apex/configure_skill_bridge_group_roles.apex`. Add designated test users after creation.
- [x] Share open Jobs with student specialists and share all lifecycle Jobs with employer specialists and coordinators. Share categorized Companies to the relevant groups. Regional-specific sharing still requires a region field.
- [x] Configure persona field-level security for student/employer/reviewer permission sets, including restrictions on student contact details and integration keys.
- [ ] Validate field-level security and record visibility through test-user logins; approval-note access awaits an approval workflow.
- [ ] Verify each persona with **Login As** or a separate browser session and record positive and negative access tests.

Do not mark the multi-tier security epic complete until the unchecked items are deployed and the persona access tests are captured.
