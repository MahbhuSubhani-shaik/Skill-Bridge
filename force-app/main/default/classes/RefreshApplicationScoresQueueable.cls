public with sharing class RefreshApplicationScoresQueueable implements Queueable {
  private final Set<Id> applicationIds;

  public RefreshApplicationScoresQueueable(Set<Id> applicationIds) {
    this.applicationIds = applicationIds == null
      ? new Set<Id>()
      : applicationIds.clone();
  }

  public void execute(QueueableContext context) {
    if (applicationIds.isEmpty()) {
      return;
    }

    List<Application__c> applications = [
      SELECT Id, Student__c, Job__c
      FROM Application__c
      WHERE Id IN :applicationIds
    ];
    List<Application__c> updates = new List<Application__c>();
    for (Application__c application : applications) {
      if (application.Student__c == null || application.Job__c == null) {
        continue;
      }
      SkillMatchResult match = SkillMatchingService.evaluate(
        application.Student__c,
        application.Job__c
      );
      updates.add(
        new Application__c(
          Id = application.Id,
          Skill_Match_Percentage__c = match.skillMatchPercentage
        )
      );
    }
    if (!updates.isEmpty()) {
      update updates;
    }
  }
}
