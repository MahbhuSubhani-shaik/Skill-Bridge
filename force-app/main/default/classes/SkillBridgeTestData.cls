@IsTest
public class SkillBridgeTestData {
  public static Student__c createStudent(
    String studentName,
    String rollNumber,
    Decimal cgpa,
    List<String> skillNames
  ) {
    College__c college = new College__c(Name = 'Test College ' + rollNumber);
    insert college;

    Student__c student = new Student__c(
      Name = studentName,
      Roll_Number__c = rollNumber,
      Department__c = 'CSE',
      CGPA__c = cgpa,
      College__c = college.Id
    );
    setStudentBranch(student, 'CSE');
    insert student;

    List<Skill__c> skills = new List<Skill__c>();
    for (String skillName : skillNames) {
      skills.add(new Skill__c(Name = skillName, Student__c = student.Id));
    }
    if (!skills.isEmpty()) {
      insert skills;
    }
    return student;
  }

  public static Job__c createJob(
    String jobName,
    Decimal minimumCgpa,
    String requiredSkills
  ) {
    Company__c company = new Company__c(Name = 'Test Company');
    insert company;

    Job__c job = new Job__c(
      Name = jobName,
      Company__c = company.Id,
      Required_Skills__c = requiredSkills,
      Minimum_CGPA__c = minimumCgpa,
      Location__c = 'Hyderabad',
      Job_Type__c = 'Full-time',
      Status__c = 'Open'
    );
    insert job;
    return job;
  }

  public static void setStudentBranch(Student__c student, String preferred) {
    Map<String, Schema.SObjectField> fields = Schema.SObjectType.Student__c.fields.getMap();
    if (!fields.containsKey('Branch__c')) {
      return;
    }

    Schema.DescribeFieldResult branchField = fields.get('Branch__c')
      .getDescribe();
    if (branchField.getType() == Schema.DisplayType.Picklist) {
      String fallback;
      String selected;
      for (Schema.PicklistEntry option : branchField.getPicklistValues()) {
        if (!option.isActive()) {
          continue;
        }
        if (fallback == null) {
          fallback = option.getValue();
        }
        if (option.getValue().equalsIgnoreCase(preferred)) {
          selected = option.getValue();
          break;
        }
      }
      if (selected == null) {
        selected = fallback;
      }
      if (selected != null) {
        student.put('Branch__c', selected);
      }
    } else if (
      branchField.getType() == Schema.DisplayType.String ||
      branchField.getType() == Schema.DisplayType.TextArea
    ) {
      student.put('Branch__c', preferred);
    }
  }
}
