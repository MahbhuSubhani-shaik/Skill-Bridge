@IsTest
private class RefreshApplicationScoresQueueableTest {
  @IsTest
  static void refreshesMissingScoreAsynchronously() {
    Student__c student = SkillBridgeTestData.createStudent(
      'Queue Student',
      'QUEUE-001',
      8,
      new List<String>{ 'Java' }
    );
    Job__c job = SkillBridgeTestData.createJob('Queue Job', 7, 'Java, SQL');
    Application__c application = new Application__c(
      Student__c = student.Id,
      Job__c = job.Id
    );
    insert application;

    Test.startTest();
    System.enqueueJob(
      new RefreshApplicationScoresQueueable(new Set<Id>{ application.Id })
    );
    Test.stopTest();

    Application__c refreshed = [
      SELECT Skill_Match_Percentage__c
      FROM Application__c
      WHERE Id = :application.Id
    ];
    System.assertEquals(50.00, refreshed.Skill_Match_Percentage__c);
  }

  @IsTest
  static void acceptsEmptyApplicationSet() {
    Test.startTest();
    System.enqueueJob(new RefreshApplicationScoresQueueable(null));
    Test.stopTest();
    System.assert(true, 'An empty refresh request completes without error.');
  }

  @IsTest
  static void invocableActionQueuesRefresh() {
    Student__c student = SkillBridgeTestData.createStudent(
      'Invocable Queue Student',
      'QUEUE-002',
      8,
      new List<String>{ 'Java' }
    );
    Job__c job = SkillBridgeTestData.createJob(
      'Invocable Queue Job',
      7,
      'Java, SQL'
    );
    Application__c application = new Application__c(
      Student__c = student.Id,
      Job__c = job.Id
    );
    insert application;

    Test.startTest();
    QueueApplicationScoreRefreshAction.enqueue(new List<Id>{ application.Id });
    Test.stopTest();

    Application__c refreshed = [
      SELECT Skill_Match_Percentage__c
      FROM Application__c
      WHERE Id = :application.Id
    ];
    System.assertEquals(50.00, refreshed.Skill_Match_Percentage__c);
  }
}
