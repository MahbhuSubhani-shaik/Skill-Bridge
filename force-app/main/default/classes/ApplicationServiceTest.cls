@IsTest
private class ApplicationServiceTest {
  @TestSetup
  static void setupData() {
    College__c c = new College__c(Name = 'North College');
    insert c;
    Student__c qualified = new Student__c(
      Name = 'Asha Rao',
      Roll_Number__c = 'SB-101',
      Department__c = 'CSE',
      CGPA__c = 8.00,
      College__c = c.Id
    );
    Student__c unqualified = new Student__c(
      Name = 'Ravi Dev',
      Roll_Number__c = 'SB-102',
      Department__c = 'IT',
      CGPA__c = 6.00,
      College__c = c.Id
    );
    SkillBridgeTestData.setStudentBranch(qualified, 'CSE');
    SkillBridgeTestData.setStudentBranch(unqualified, 'IT');
    insert new List<Student__c>{ qualified, unqualified };
    insert new List<Skill__c>{
      new Skill__c(Name = 'Java', Student__c = qualified.Id),
      new Skill__c(Name = 'Python', Student__c = qualified.Id)
    };
    Company__c co = new Company__c(Name = 'Bridge Labs');
    insert co;
    insert new Job__c(
      Name = 'Developer Intern',
      Company__c = co.Id,
      Required_Skills__c = 'Java; Python',
      Minimum_CGPA__c = 7.00,
      Location__c = 'Hyderabad',
      Job_Type__c = 'Internship',
      Status__c = 'Open'
    );
  }
  @IsTest
  static void createsApplicationAndTriggerDefaults() {
    Student__c s = [
      SELECT Id
      FROM Student__c
      WHERE Roll_Number__c = 'SB-101'
      LIMIT 1
    ];
    Job__c j = [SELECT Id FROM Job__c LIMIT 1];
    Application__c a = ApplicationService.applyForJob(s.Id, j.Id);
    System.assertEquals('Applied', a.Status__c);
    System.assertEquals(Date.today(), a.Applied_Date__c);
    System.assertEquals(100.00, a.Skill_Match_Percentage__c);
  }
  @IsTest
  static void rejectsLowCgpaAndDuplicate() {
    Student__c low = [
      SELECT Id
      FROM Student__c
      WHERE Roll_Number__c = 'SB-102'
      LIMIT 1
    ];
    Job__c j = [SELECT Id FROM Job__c LIMIT 1];
    Boolean rejected = false;
    try {
      ApplicationService.applyForJob(low.Id, j.Id);
    } catch (AuraHandledException e) {
      rejected = true;
    }
    System.assertEquals(true, rejected);
    Student__c good = [
      SELECT Id
      FROM Student__c
      WHERE Roll_Number__c = 'SB-101'
      LIMIT 1
    ];
    ApplicationService.applyForJob(good.Id, j.Id);
    rejected = false;
    try {
      ApplicationService.applyForJob(good.Id, j.Id);
    } catch (AuraHandledException e) {
      rejected = true;
    }
    System.assertEquals(true, rejected);
    System.assertEquals(
      1,
      [
        SELECT COUNT()
        FROM Application__c
        WHERE Student__c = :good.Id AND Job__c = :j.Id
      ]
    );
  }
  @IsTest
  static void rejectsMissingAndClosedApplications() {
    Boolean rejected = false;
    try {
      ApplicationService.applyForJob(null, null);
    } catch (AuraHandledException e) {
      rejected = true;
    }
    System.assertEquals(true, rejected);
    Student__c s = [
      SELECT Id
      FROM Student__c
      WHERE Roll_Number__c = 'SB-101'
      LIMIT 1
    ];
    Job__c j = [SELECT Id, Status__c FROM Job__c LIMIT 1];
    j.Status__c = 'Closed';
    update j;
    rejected = false;
    try {
      ApplicationService.applyForJob(s.Id, j.Id);
    } catch (AuraHandledException e) {
      rejected = true;
    }
    System.assertEquals(true, rejected);
  }
}
