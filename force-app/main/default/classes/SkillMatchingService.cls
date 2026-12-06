public with sharing class SkillMatchingService {
  private static final Integer DEFAULT_MAXIMUM_JOB_RESULTS = 200;
  private static final Decimal DEFAULT_MINIMUM_MATCH_PERCENTAGE = 0;

  @AuraEnabled(cacheable=true)
  public static List<SkillMatchResult> getJobMatches(Id studentId) {
    if (studentId == null)
      return new List<SkillMatchResult>();
    Student__c student = [
      SELECT Id, Name, CGPA__c, (SELECT Name FROM Skills__r)
      FROM Student__c
      WHERE Id = :studentId
      LIMIT 1
    ];
    List<Job__c> jobs = [
      SELECT
        Id,
        Name,
        Company__r.Name,
        Required_Skills__c,
        Minimum_CGPA__c,
        Location__c,
        Job_Type__c,
        Status__c
      FROM Job__c
      WHERE Status__c = 'Open'
      ORDER BY CreatedDate DESC
      LIMIT :getMaximumJobResults()
    ];
    Set<Id> jobIds = new Map<Id, Job__c>(jobs).keySet();
    Set<Id> appliedJobIds = new Set<Id>();
    for (Application__c application : [
      SELECT Job__c
      FROM Application__c
      WHERE Student__c = :studentId AND Job__c IN :jobIds
    ])
      appliedJobIds.add(application.Job__c);
    List<SkillMatchResult> result = new List<SkillMatchResult>();
    for (Job__c job : jobs) {
      SkillMatchResult match = evaluate(student, job);
      match.hasApplied = appliedJobIds.contains(job.Id);
      match.eligible =
        match.cgpaEligible &&
        match.skillMatchPercentage >= getMinimumMatchPercentage() &&
        !match.hasApplied;
      result.add(match);
    }
    return result;
  }
  @AuraEnabled(cacheable=true)
  public static SkillMatchResult evaluate(Id studentId, Id jobId) {
    if (studentId == null || jobId == null)
      throw new AuraHandledException('A student and job are required.');
    Student__c student = [
      SELECT Id, Name, CGPA__c, (SELECT Name FROM Skills__r)
      FROM Student__c
      WHERE Id = :studentId
      LIMIT 1
    ];
    Job__c job = [
      SELECT
        Id,
        Name,
        Company__r.Name,
        Required_Skills__c,
        Minimum_CGPA__c,
        Location__c,
        Job_Type__c,
        Status__c
      FROM Job__c
      WHERE Id = :jobId
      LIMIT 1
    ];
    SkillMatchResult result = evaluate(student, job);
    result.eligible =
      result.cgpaEligible &&
      result.skillMatchPercentage >= getMinimumMatchPercentage();
    return result;
  }

  private static Skill_Matching_Policy__mdt getPolicy() {
    return Skill_Matching_Policy__mdt.getInstance('Default');
  }

  private static Integer getMaximumJobResults() {
    Skill_Matching_Policy__mdt policy = getPolicy();
    if (policy == null || policy.Maximum_Job_Results__c == null) {
      return DEFAULT_MAXIMUM_JOB_RESULTS;
    }
    return Math.max(1, Math.min(200, policy.Maximum_Job_Results__c.intValue()));
  }

  private static Decimal getMinimumMatchPercentage() {
    Skill_Matching_Policy__mdt policy = getPolicy();
    return policy == null ||
      policy.Minimum_Eligible_Match__c == null
      ? DEFAULT_MINIMUM_MATCH_PERCENTAGE
      : policy.Minimum_Eligible_Match__c;
  }

  private static SkillMatchResult evaluate(Student__c student, Job__c job) {
    Map<String, String> required = new Map<String, String>();
    if (!String.isBlank(job.Required_Skills__c))
      for (String token : job.Required_Skills__c.split('[,;]')) {
        String skill = token.trim();
        if (!String.isBlank(skill))
          required.put(skill.toLowerCase(), skill);
      }
    Set<String> owned = new Set<String>();
    for (Skill__c skill : student.Skills__r)
      if (!String.isBlank(skill.Name))
        owned.add(skill.Name.trim().toLowerCase());
    List<String> matched = new List<String>();
    List<String> missing = new List<String>();
    for (String key : required.keySet()) {
      if (owned.contains(key))
        matched.add(required.get(key));
      else
        missing.add(required.get(key));
    }
    matched.sort();
    missing.sort();
    Decimal percent = required.isEmpty()
      ? 0
      : (Decimal.valueOf(String.valueOf(matched.size())) *
          100 /
          required.size())
          .setScale(2);
    Boolean cgpaOk =
      student.CGPA__c != null &&
      (job.Minimum_CGPA__c == null ||
      student.CGPA__c >= job.Minimum_CGPA__c);
    return new SkillMatchResult(job, percent, matched, missing, cgpaOk);
  }
}
