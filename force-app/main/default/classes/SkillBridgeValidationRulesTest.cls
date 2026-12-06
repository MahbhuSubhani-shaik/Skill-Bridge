@IsTest
private class SkillBridgeValidationRulesTest {
  @IsTest
  static void rejectsCgpaOutsideScale() {
    College__c college = new College__c(Name = 'Validation College');
    insert college;
    Student__c student = new Student__c(
      Name = 'Invalid CGPA Student',
      Roll_Number__c = 'VALID-001',
      College__c = college.Id,
      CGPA__c = -1
    );
    SkillBridgeTestData.setStudentBranch(student, 'CSE');

    try {
      insert student;
      System.assert(false, 'A CGPA below 0 should be rejected.');
    } catch (DmlException error) {
      System.assertEquals(
        'FIELD_CUSTOM_VALIDATION_EXCEPTION',
        String.valueOf(error.getDmlStatusCode(0))
      );
    }
  }

  @IsTest
  static void rejectsOpenJobWithoutCompanyOrSkills() {
    Job__c job = new Job__c(
      Name = 'Incomplete Open Job',
      Status__c = 'Open',
      Job_Type__c = 'Full-time'
    );

    try {
      insert job;
      System.assert(false, 'An open job requires a company and skills.');
    } catch (DmlException error) {
      System.assertEquals(
        'FIELD_CUSTOM_VALIDATION_EXCEPTION',
        String.valueOf(error.getDmlStatusCode(0))
      );
    }
  }

  @IsTest
  static void rejectsMatchPercentageAboveOneHundred() {
    Student__c student = SkillBridgeTestData.createStudent(
      'Score Student',
      'VALID-002',
      8,
      new List<String>{ 'Apex' }
    );
    Job__c job = SkillBridgeTestData.createJob('Score Job', 7, 'Apex');
    Application__c application = new Application__c(
      Student__c = student.Id,
      Job__c = job.Id,
      Skill_Match_Percentage__c = 101
    );

    try {
      insert application;
      System.assert(false, 'A match score above 100 should be rejected.');
    } catch (DmlException error) {
      System.assertEquals(
        'FIELD_CUSTOM_VALIDATION_EXCEPTION',
        String.valueOf(error.getDmlStatusCode(0))
      );
    }
  }
}
