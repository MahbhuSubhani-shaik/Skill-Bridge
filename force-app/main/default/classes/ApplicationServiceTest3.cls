@IsTest
private class ApplicationServiceTest3 {
  @IsTest
  static void testSuccessfulApplication() {
    Student__c student = SkillBridgeTestData.createStudent(
      'Rahul',
      'TEST101',
      8,
      new List<String>{ 'Java', 'Python' }
    );
    Job__c job = SkillBridgeTestData.createJob(
      'Python Developer',
      7,
      'Java, Python'
    );

    Test.startTest();
    Application__c application = ApplicationService.applyForJob(
      student.Id,
      job.Id
    );
    Test.stopTest();

    System.assertEquals(100.00, application.Skill_Match_Percentage__c);
    System.assertEquals('Applied', application.Status__c);
  }

  @IsTest
  static void testCgpaRejection() {
    Student__c student = SkillBridgeTestData.createStudent(
      'Arun',
      'TEST102',
      6,
      new List<String>{ 'Java', 'Python' }
    );
    Job__c job = SkillBridgeTestData.createJob(
      'Python Developer',
      8,
      'Java, Python'
    );

    Boolean rejected = false;
    try {
      ApplicationService.applyForJob(student.Id, job.Id);
    } catch (AuraHandledException e) {
      rejected = true;
    }
    System.assertEquals(true, rejected);
  }

  @IsTest
  static void testDuplicateApplication() {
    Student__c student = SkillBridgeTestData.createStudent(
      'Kiran',
      'TEST103',
      9,
      new List<String>{ 'Java', 'Python' }
    );
    Job__c job = SkillBridgeTestData.createJob(
      'Python Developer',
      7,
      'Java, Python'
    );
    ApplicationService.applyForJob(student.Id, job.Id);

    Boolean rejected = false;
    try {
      ApplicationService.applyForJob(student.Id, job.Id);
    } catch (AuraHandledException e) {
      rejected = true;
    }
    System.assertEquals(true, rejected);
  }
}
