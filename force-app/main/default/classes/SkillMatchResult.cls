public class SkillMatchResult {
  @AuraEnabled
  public Id jobId { get; set; }
  @AuraEnabled
  public String jobTitle { get; set; }
  @AuraEnabled
  public String companyName { get; set; }
  @AuraEnabled
  public String location { get; set; }
  @AuraEnabled
  public String jobType { get; set; }
  @AuraEnabled
  public Decimal minimumCgpa { get; set; }
  @AuraEnabled
  public Decimal skillMatchPercentage { get; set; }
  @AuraEnabled
  public List<String> matchedSkills { get; set; }
  @AuraEnabled
  public List<String> missingSkills { get; set; }
  @AuraEnabled
  public Boolean cgpaEligible { get; set; }
  @AuraEnabled
  public Boolean eligible { get; set; }
  @AuraEnabled
  public Boolean hasApplied { get; set; }
  public SkillMatchResult(
    Job__c job,
    Decimal percent,
    List<String> matched,
    List<String> missing,
    Boolean cgpaOk
  ) {
    jobId = job.Id;
    jobTitle = job.Name;
    companyName = job.Company__r == null ? '' : job.Company__r.Name;
    location = job.Location__c;
    jobType = job.Job_Type__c;
    minimumCgpa = job.Minimum_CGPA__c;
    skillMatchPercentage = percent;
    matchedSkills = matched;
    missingSkills = missing;
    cgpaEligible = cgpaOk;
    eligible = cgpaOk;
    hasApplied = false;
  }
}
