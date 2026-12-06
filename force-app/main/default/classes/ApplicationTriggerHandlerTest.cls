@IsTest
private class ApplicationTriggerHandlerTest {
  @IsTest
  static void appliesFallbackDefaultsToNewRecords() {
    Application__c defaulted = new Application__c();
    Application__c preserved = new Application__c(
      Status__c = 'Hired',
      Applied_Date__c = Date.newInstance(2026, 1, 15)
    );

    ApplicationTriggerHandler.beforeInsert(
      new List<Application__c>{ defaulted, preserved }
    );

    System.assertEquals('Applied', defaulted.Status__c);
    System.assertEquals(Date.today(), defaulted.Applied_Date__c);
    System.assertEquals('Hired', preserved.Status__c);
    System.assertEquals(
      Date.newInstance(2026, 1, 15),
      preserved.Applied_Date__c
    );
  }
}
