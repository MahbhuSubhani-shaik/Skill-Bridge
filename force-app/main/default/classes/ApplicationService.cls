public with sharing class ApplicationService {
  @AuraEnabled(cacheable=true)
  public static List<Student__c> getStudents() {
    return [
      SELECT Id, Name, Roll_Number__c, CGPA__c, Department__c
      FROM Student__c
      ORDER BY Name
      LIMIT 500
    ];
  }
  @AuraEnabled
  public static Application__c applyForJob(Id studentId, Id jobId) {
    if (studentId == null || jobId == null)
      throw new AuraHandledException(
        'Choose a student and a job before applying.'
      );
    List<Student__c> students = [
      SELECT Id
      FROM Student__c
      WHERE Id = :studentId
      LIMIT 1
    ];
    if (students.isEmpty())
      throw new AuraHandledException(
        'The selected student could not be found.'
      );
    List<Job__c> jobs = [
      SELECT Id, Status__c
      FROM Job__c
      WHERE Id = :jobId
      LIMIT 1
    ];
    if (jobs.isEmpty())
      throw new AuraHandledException('The selected job could not be found.');
    if (jobs[0].Status__c != 'Open')
      throw new AuraHandledException(
        'Applications are only accepted for open jobs.'
      );
    List<Application__c> prior = [
      SELECT Id
      FROM Application__c
      WHERE Student__c = :studentId AND Job__c = :jobId
      LIMIT 1
    ];
    if (!prior.isEmpty())
      throw new AuraHandledException(
        'This student has already applied for this job.'
      );
    SkillMatchResult match = SkillMatchingService.evaluate(studentId, jobId);
    if (!match.eligible)
      throw new AuraHandledException(
        'The student does not meet this job\'s CGPA or skill-match requirements.'
      );
    Application__c application = new Application__c(
      Student__c = studentId,
      Job__c = jobId,
      Skill_Match_Percentage__c = match.skillMatchPercentage
    );
    insert application;
    return [
      SELECT
        Id,
        Name,
        Student__c,
        Job__c,
        Status__c,
        Applied_Date__c,
        Skill_Match_Percentage__c
      FROM Application__c
      WHERE Id = :application.Id
      LIMIT 1
    ];
  }
}
