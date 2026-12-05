@IsTest
private class SkillMatchingExtraTest {
  @IsTest
  static void testMatch() {
    Student__c student = SkillBridgeTestData.createStudent(
      'Rahul',
      'EXTRA101',
      8,
      new List<String>{ 'Java', 'Python', 'SQL' }
    );
    Job__c job = SkillBridgeTestData.createJob(
      'Developer',
      7,
      'Java, Python, SQL, Salesforce'
    );

    SkillMatchResult result = SkillMatchingService.evaluate(student.Id, job.Id);
    System.assertEquals(75.00, result.skillMatchPercentage);
    System.assertEquals(new List<String>{ 'Salesforce' }, result.missingSkills);
  }

  @IsTest
  static void testEmptySkills() {
    Student__c student = SkillBridgeTestData.createStudent(
      'No Skills',
      'EXTRA102',
      8,
      new List<String>()
    );
    Job__c job = SkillBridgeTestData.createJob('Developer', 7, 'Java, Python');

    SkillMatchResult result = SkillMatchingService.evaluate(student.Id, job.Id);
    System.assertEquals(0, result.skillMatchPercentage);
    System.assertEquals(2, result.missingSkills.size());
  }

  @IsTest
  static void testCgpaEligibility() {
    Student__c student = SkillBridgeTestData.createStudent(
      'Eligible Student',
      'EXTRA103',
      8,
      new List<String>{ 'Java' }
    );
    Job__c job = SkillBridgeTestData.createJob('Developer', 7, 'Java');
    System.assertEquals(
      true,
      SkillMatchingService.evaluate(student.Id, job.Id).cgpaEligible
    );

    update new Student__c(Id = student.Id, CGPA__c = 6);
    System.assertEquals(
      false,
      SkillMatchingService.evaluate(student.Id, job.Id).cgpaEligible
    );
  }

  @IsTest
  static void testEligibilityResult() {
    Student__c student = SkillBridgeTestData.createStudent(
      'Partial Match',
      'EXTRA104',
      8,
      new List<String>{ 'Java', 'Python', 'SQL' }
    );
    Job__c job = SkillBridgeTestData.createJob(
      'Developer',
      7,
      'Java, Python, SQL, Salesforce'
    );

    SkillMatchResult result = SkillMatchingService.evaluate(student.Id, job.Id);
    System.assertEquals(true, result.eligible);
    System.assertEquals(75.00, result.skillMatchPercentage);
  }
}
