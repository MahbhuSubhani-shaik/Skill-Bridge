@IsTest
private class SkillMatchingServiceTest2 {
  @IsTest
  static void testMatching() {
    Student__c student = SkillBridgeTestData.createStudent(
      'Rahul',
      'MATCH201',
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
  }

  @IsTest
  static void testCgpa() {
    Student__c student = SkillBridgeTestData.createStudent(
      'High CGPA Student',
      'MATCH202',
      8.5,
      new List<String>{ 'Java' }
    );
    Job__c job = SkillBridgeTestData.createJob('Developer', 7.0, 'Java');

    System.assertEquals(
      true,
      SkillMatchingService.evaluate(student.Id, job.Id).cgpaEligible
    );
  }
}
