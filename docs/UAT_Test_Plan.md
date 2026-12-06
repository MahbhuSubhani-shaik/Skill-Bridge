# Skill Bridge user acceptance test plan

## Test environment

Salesforce Developer Edition org alias: `SkillBridge`. Execute with seeded demo records only. Check for duplicate Roll Numbers and existing applications before seeding. Do not use production or personal data.

## Scenarios

| ID     | Scenario                                              | Expected result                                                                      | Evidence to capture                     |
| ------ | ----------------------------------------------------- | ------------------------------------------------------------------------------------ | --------------------------------------- |
| UAT-01 | Open the Skill Bridge app and Placements tab          | App and placement component load; student and job data appear                        | App launcher and Placements screenshots |
| UAT-02 | Select a student and open job with overlapping skills | Match percentage, matched/missing skills, CGPA eligibility, and job type are correct | Component screenshot and record IDs     |
| UAT-03 | Filter job type                                       | Only jobs of the selected type are displayed                                         | Component screenshot                    |
| UAT-04 | Apply for an eligible job once                        | One Application is created with Applied status/date and calculated match percentage  | Application record and SOQL result      |
| UAT-05 | Apply twice to the same student/job                   | Duplicate application is prevented and the UI shows feedback                         | UI message and unchanged row count      |
| UAT-06 | Apply to a closed job or job below minimum CGPA       | Application is rejected with a clear message                                         | UI message and unchanged row count      |
| UAT-07 | Create invalid student/job/application values         | Corresponding validation rule prevents save                                          | Salesforce validation error             |
| UAT-08 | Run local Apex test suite                             | All tests pass; retain coverage output                                               | CLI output with run ID/date             |
| UAT-09 | Open application and student reports and dashboard    | Groupings and chart totals match the report data                                     | Report/dashboard screenshots            |
| UAT-10 | Upsert the same Company external ID twice             | First operation inserts; second updates the same record without creating a duplicate | Bulk job results and SOQL count         |
| UAT-11 | Verify each specialist/reviewer persona               | Users can perform only their assigned work and cannot edit restricted fields         | Access matrix with login-as screenshots |

Record the tester, date, org ID, test data, pass/fail, and evidence URL for each scenario. UAT-01 through UAT-08 have partial development or test coverage; live user acceptance evidence has not yet been attached. UAT-09 through UAT-11 remain to be executed as specified.
