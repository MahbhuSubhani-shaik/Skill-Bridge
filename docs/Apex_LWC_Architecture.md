# Skill Bridge Apex and LWC architecture

## Request flow

```mermaid
flowchart LR
  UI[skillBridgePlacements LWC] -->|studentId, filters| Match[SkillMatchingService]
  UI -->|studentId, jobId| Apply[ApplicationService]
  Apply --> DB[(Student, Skill, Job, Application)]
  Apply --> Match
  Apply --> Trigger[ApplicationTrigger]
  Trigger --> Handler[ApplicationTriggerHandler]
  Flow[Application record-triggered Flow] -->|sets missing defaults| DB
  Invocable[ApplyForJobFlowAction] --> Apply
  RefreshAction[QueueApplicationScoreRefreshAction] --> Queue[RefreshApplicationScoresQueueable]
  Queue --> DB
  Policy[Skill_Matching_Policy__mdt] --> Match
```

## Responsibilities

| Layer               | Component                                                       | Responsibility                                                                                                                                                  |
| ------------------- | --------------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| View                | `force-app/main/default/lwc/skillBridgePlacements`              | Student/job selection, job-type filtering, loading and no-result feedback, match details, eligibility, application action, and user-facing errors.              |
| Client controller   | `skillBridgePlacements.js`                                      | Calls Apex, derives action labels, refreshes wired data after apply, and tracks component state.                                                                |
| Application service | `ApplicationService`                                            | Validates records, job status, duplicate applications, and CGPA; calculates the match and creates the application.                                              |
| Matching service    | `SkillMatchingService`                                          | Loads student skills/open jobs, normalizes skill names, calculates match percentage and eligibility, and applies metadata-configured result/threshold settings. |
| Trigger framework   | `ApplicationTrigger` → `ApplicationTriggerHandler`              | Keeps the trigger thin and applies fallback defaults before insert if values remain blank.                                                                      |
| Declarative layer   | `Skill_Bridge_Application_Automation` flow and validation rules | Sets defaults and rejects invalid record values.                                                                                                                |
| Flow integration    | `ApplyForJobFlowAction`, `QueueApplicationScoreRefreshAction`   | Makes application submission and asynchronous score refresh available to Flow.                                                                                  |
| Async processing    | `RefreshApplicationScoresQueueable`                             | Recalculates missing application scores in a separate transaction.                                                                                              |
| Configuration       | `Skill_Matching_Policy__mdt`                                    | Holds the maximum job query result and minimum match threshold without hard-coding those settings in the service.                                               |

The services use `with sharing` for record access. Apex methods should be exposed only through the assigned permission set, and the platform profile/OWD/sharing rules must still be configured and tested for each persona. The current `Skill_Bridge_User` permission set is broad and is not a substitute for that security work.

## Tests

Test classes cover matching, eligibility, application business rules, trigger defaults, validation rules, Flow actions, and Queueable score refresh. The latest separate synchronous `RunLocalTests` run passed 27 tests with 91% org-wide coverage. The manifest deployment also passed its 25-test deployment run.
