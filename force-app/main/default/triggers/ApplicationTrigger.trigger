trigger ApplicationTrigger on Application__c(before insert) {
  for (Application__c application : Trigger.new) {
    if (String.isBlank(application.Status__c))
      application.Status__c = 'Applied';
    if (application.Applied_Date__c == null)
      application.Applied_Date__c = Date.today();
  }
}
