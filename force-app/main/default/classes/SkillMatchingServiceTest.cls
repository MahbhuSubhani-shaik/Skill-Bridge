@IsTest
private class SkillMatchingServiceTest {
  @TestSetup
  static void setupData() {
    College__c college = new College__c(Name = 'North College');
    insert college;
    Student__c student = new Student__c(
      Name = 'Asha Rao',
      Roll_Number__c = 'SB-001',
      Department__c = 'CSE',
      CGPA__c = 8.00,
      College__c = college.Id
    );
    SkillBridgeTestData.setStudentBranch(student, 'CSE');
    insert student;
    insert new List<Skill__c>{
      new Skill__c(Name = 'Java', Student__c = student.Id),
      new Skill__c(Name = 'Python', Student__c = student.Id),
      new Skill__c(Name = 'SQL', Student__c = student.Id)
    };
    Company__c company = new Company__c(Name = 'Bridge Labs');
    insert company;
    insert new Job__c(
      Name = 'Junior Developer',
      Company__c = company.Id,
      Required_Skills__c = 'Java, Python; SQL; Salesforce',
      Minimum_CGPA__c = 7.00,
      Location__c = 'Hyderabad',
      Job_Type__c = 'Full-time',
      Status__c = 'Open'
    );
  }
  @IsTest
  static void calculatesMatchAndMissingSkills() {
    Student__c s = [
      SELECT Id
      FROM Student__c
      WHERE Roll_Number__c = 'SB-001'
      LIMIT 1
    ];
    Job__c j = [SELECT Id FROM Job__c LIMIT 1];
    SkillMatchResult r = SkillMatchingService.evaluate(s.Id, j.Id);
    System.assertEquals(75.00, r.skillMatchPercentage);
    System.assertEquals(3, r.matchedSkills.size());
    System.assertEquals(new List<String>{ 'Salesforce' }, r.missingSkills);
    System.assertEquals(true, r.cgpaEligible);
    System.assertEquals('Bridge Labs', r.companyName);
  }
  @IsTest
  static void normalizesAndDeduplicatesRequirements() {
    Student__c s = [
      SELECT Id
      FROM Student__c
      WHERE Roll_Number__c = 'SB-001'
      LIMIT 1
    ];
    Job__c j = [SELECT Id, Required_Skills__c FROM Job__c LIMIT 1];
    j.Required_Skills__c = 'java; PYTHON, sql, JAVA';
    update j;
    SkillMatchResult r = SkillMatchingService.evaluate(s.Id, j.Id);
    System.assertEquals(100.00, r.skillMatchPercentage);
    System.assertEquals(3, r.matchedSkills.size());
    System.assertEquals(0, r.missingSkills.size());
  }
  @IsTest
  static void checksCgpaAndReturnsOpenJobs() {
    Student__c s = [
      SELECT Id, CGPA__c
      FROM Student__c
      WHERE Roll_Number__c = 'SB-001'
      LIMIT 1
    ];
    Job__c j = [SELECT Id FROM Job__c LIMIT 1];
    s.CGPA__c = 6.50;
    update s;
    System.assertEquals(
      false,
      SkillMatchingService.evaluate(s.Id, j.Id).eligible
    );
    System.assertEquals(1, SkillMatchingService.getJobMatches(s.Id).size());
  }
}
