College__c college = new College__c(
  Name = 'Skill Bridge Demo College',
  City__c = 'Hyderabad',
  State__c = 'Telangana'
);
insert college;

Object qualifiedBranch = 'CSE';
Object developingBranch = 'IT';
Boolean branchCanBeSet = true;
Map<String, Schema.SObjectField> studentFields = Schema.SObjectType.Student__c.fields.getMap();
if (studentFields.containsKey('Branch__c')) {
  Schema.DescribeFieldResult branchField = studentFields.get('Branch__c')
    .getDescribe();
  if (
    branchField.getType() == Schema.DisplayType.Picklist ||
    branchField.getType() == Schema.DisplayType.MultiPicklist
  ) {
    String firstActiveBranch;
    String cseBranch;
    String itBranch;
    for (Schema.PicklistEntry option : branchField.getPicklistValues()) {
      if (!option.isActive())
        continue;
      String value = option.getValue();
      String normalized = value.toLowerCase();
      if (firstActiveBranch == null)
        firstActiveBranch = value;
      if (normalized == 'cse' || normalized.contains('computer science'))
        cseBranch = value;
      if (normalized == 'it' || normalized.contains('information technology'))
        itBranch = value;
    }
    if (cseBranch != null)
      qualifiedBranch = cseBranch;
    else if (firstActiveBranch != null)
      qualifiedBranch = firstActiveBranch;
    if (itBranch != null)
      developingBranch = itBranch;
    else if (firstActiveBranch != null)
      developingBranch = firstActiveBranch;
    else
      branchCanBeSet = false;
  } else if (
    branchField.getType() == Schema.DisplayType.String ||
    branchField.getType() == Schema.DisplayType.TextArea
  ) {
    qualifiedBranch = 'CSE';
    developingBranch = 'IT';
  } else if (branchField.getType() == Schema.DisplayType.Reference) {
    List<Schema.SObjectType> referenceTypes = branchField.getReferenceTo();
    if (!referenceTypes.isEmpty()) {
      String referenceObject = referenceTypes[0].getDescribe().getName();
      List<SObject> branches = Database.query(
        'SELECT Id FROM ' + referenceObject + ' LIMIT 1'
      );
      if (branches.isEmpty()) {
        System.debug(
          LoggingLevel.ERROR,
          'Student.Branch__c is a lookup, but no related branch record exists to use for the demo students.'
        );
        branchCanBeSet = false;
      } else {
        qualifiedBranch = branches[0].get('Id');
        developingBranch = qualifiedBranch;
      }
    }
  }
}

Student__c qualified = new Student__c(
  Name = 'Asha Rao',
  Roll_Number__c = 'SB-DEMO-001',
  Department__c = 'CSE',
  CGPA__c = 8.20,
  Student_Fee__c = 45000,
  College__c = college.Id
);
Student__c developing = new Student__c(
  Name = 'Ravi Dev',
  Roll_Number__c = 'SB-DEMO-002',
  Department__c = 'IT',
  CGPA__c = 6.50,
  Student_Fee__c = 42000,
  College__c = college.Id
);
if (studentFields.containsKey('Branch__c') && branchCanBeSet) {
  qualified.put('Branch__c', qualifiedBranch);
  developing.put('Branch__c', developingBranch);
}
insert new List<Student__c>{ qualified, developing };

insert new List<Skill__c>{
  new Skill__c(
    Name = 'Java',
    Student__c = qualified.Id,
    Proficiency__c = 'Intermediate'
  ),
  new Skill__c(
    Name = 'Python',
    Student__c = qualified.Id,
    Proficiency__c = 'Intermediate'
  ),
  new Skill__c(
    Name = 'SQL',
    Student__c = qualified.Id,
    Proficiency__c = 'Beginner'
  ),
  new Skill__c(
    Name = 'Communication',
    Student__c = qualified.Id,
    Proficiency__c = 'Advanced'
  ),
  new Skill__c(
    Name = 'HTML',
    Student__c = developing.Id,
    Proficiency__c = 'Beginner'
  )
};

Company__c company = new Company__c(
  Name = 'Bridge Labs',
  Industry__c = 'Technology',
  Location__c = 'Hyderabad'
);
insert company;
insert new List<Job__c>{
  new Job__c(
    Name = 'Junior Software Developer',
    Company__c = company.Id,
    Required_Skills__c = 'Java; Python, SQL; Communication',
    Minimum_CGPA__c = 7.00,
    Location__c = 'Hyderabad',
    Job_Type__c = 'Full-time',
    Status__c = 'Open'
  ),
  new Job__c(
    Name = 'Web Development Intern',
    Company__c = company.Id,
    Required_Skills__c = 'HTML; JavaScript; CSS',
    Minimum_CGPA__c = 6.00,
    Location__c = 'Remote',
    Job_Type__c = 'Internship',
    Status__c = 'Open'
  )
};
System.debug('Skill Bridge demo records created.');
