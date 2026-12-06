@IsTest
private class ApplyForJobFlowActionTest {
  @IsTest
  static void submitsEligibleApplication() {
    Student__c student = SkillBridgeTestData.createStudent(
      'Flow Student',
      'FLOW-001',
      8.5,
      new List<String>{ 'Apex', 'SOQL' }
    );
    Job__c job = SkillBridgeTestData.createJob(
      'Flow Developer',
      7,
      'Apex, SOQL'
    );

    ApplyForJobFlowAction.Request request = new ApplyForJobFlowAction.Request();
    request.studentId = student.Id;
    request.jobId = job.Id;

    List<ApplyForJobFlowAction.Result> results = ApplyForJobFlowAction.apply(
      new List<ApplyForJobFlowAction.Request>{ request }
    );

    System.assertEquals(1, results.size());
    System.assertEquals(true, results[0].success);
    System.assertNotEquals(null, results[0].applicationId);
    System.assertEquals(
      'Application submitted successfully.',
      results[0].message
    );
  }

  @IsTest
  static void returnsBusinessErrorForInvalidStudent() {
    ApplyForJobFlowAction.Request request = new ApplyForJobFlowAction.Request();
    request.jobId = SkillBridgeTestData.createJob('Flow Job', 0, 'Apex').Id;

    List<ApplyForJobFlowAction.Result> results = ApplyForJobFlowAction.apply(
      new List<ApplyForJobFlowAction.Request>{ request }
    );

    System.assertEquals(false, results[0].success);
    System.assertNotEquals(null, results[0].message);
  }
}
