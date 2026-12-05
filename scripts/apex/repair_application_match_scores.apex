List<Application__c> applications = [
  SELECT Id, Student__c, Job__c
  FROM Application__c
  WHERE Skill_Match_Percentage__c = null
    AND Student__c != null
    AND Job__c != null
];

List<Application__c> updates = new List<Application__c>();
for (Application__c application : applications) {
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
System.debug('Updated match scores on ' + updates.size() + ' application(s).');
