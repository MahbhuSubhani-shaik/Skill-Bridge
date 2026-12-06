public class ApplicationTriggerHandler {
  public static void beforeInsert(List<Application__c> applications) {
    for (Application__c application : applications) {
      if (String.isBlank(application.Status__c)) {
        application.Status__c = 'Applied';
      }
      if (application.Applied_Date__c == null) {
        application.Applied_Date__c = Date.today();
      }
    }
  }
}
