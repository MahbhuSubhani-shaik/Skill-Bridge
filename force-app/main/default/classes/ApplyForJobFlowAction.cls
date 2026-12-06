public with sharing class ApplyForJobFlowAction {
  public class Request {
    @InvocableVariable(label='Student Id' required=true)
    public Id studentId;

    @InvocableVariable(label='Job Id' required=true)
    public Id jobId;
  }

  public class Result {
    @InvocableVariable(label='Success')
    public Boolean success;

    @InvocableVariable(label='Application Id')
    public Id applicationId;

    @InvocableVariable(label='Message')
    public String message;
  }

  @InvocableMethod(
    label='Apply for Skill Bridge Job'
    description='Validates eligibility and creates a student job application.'
  )
  public static List<Result> apply(List<Request> requests) {
    List<Result> results = new List<Result>();
    for (Request request : requests) {
      Result result = new Result();
      try {
        Application__c application = ApplicationService.applyForJob(
          request.studentId,
          request.jobId
        );
        result.success = true;
        result.applicationId = application.Id;
        result.message = 'Application submitted successfully.';
      } catch (Exception error) {
        result.success = false;
        result.message = error.getMessage();
      }
      results.add(result);
    }
    return results;
  }
}
