College__c college;
List<College__c> colleges = [
  SELECT Id
  FROM College__c
  WHERE Name = 'Skill Bridge Demo College'
  LIMIT 1
];
if (colleges.isEmpty()) {
  college = new College__c(
    Name = 'Skill Bridge Demo College',
    City__c = 'Hyderabad',
    State__c = 'Telangana'
  );
  insert college;
} else {
  college = colleges[0];
}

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
      if (!option.isActive()) {
        continue;
      }
      String value = option.getValue();
      String normalized = value.toLowerCase();
      if (firstActiveBranch == null) {
        firstActiveBranch = value;
      }
      if (normalized == 'cse' || normalized.contains('computer science')) {
        cseBranch = value;
      }
      if (normalized == 'it' || normalized.contains('information technology')) {
        itBranch = value;
      }
    }
    qualifiedBranch = cseBranch != null ? cseBranch : firstActiveBranch;
    developingBranch = itBranch != null ? itBranch : firstActiveBranch;
    branchCanBeSet = firstActiveBranch != null;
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
        branchCanBeSet = false;
      } else {
        qualifiedBranch = branches[0].get('Id');
        developingBranch = qualifiedBranch;
      }
    }
  }
}

Map<String, Student__c> existingStudents = new Map<String, Student__c>();
for (Student__c existingStudent : [
  SELECT Id, Roll_Number__c
  FROM Student__c
  WHERE Roll_Number__c IN ('SB-DEMO-001', 'SB-DEMO-002')
]) {
  existingStudents.put(existingStudent.Roll_Number__c, existingStudent);
}
Student__c qualified = existingStudents.get('SB-DEMO-001');
if (qualified == null) {
  qualified = new Student__c(Roll_Number__c = 'SB-DEMO-001');
  qualified.College__c = college.Id;
}
qualified.Name = 'Asha Rao';
qualified.Department__c = 'CSE';
qualified.CGPA__c = 8.20;
qualified.Student_Fee__c = 45000;

Student__c developing = existingStudents.get('SB-DEMO-002');
if (developing == null) {
  developing = new Student__c(Roll_Number__c = 'SB-DEMO-002');
  developing.College__c = college.Id;
}
developing.Name = 'Ravi Dev';
developing.Department__c = 'IT';
developing.CGPA__c = 6.50;
developing.Student_Fee__c = 42000;
if (studentFields.containsKey('Branch__c') && branchCanBeSet) {
  qualified.put('Branch__c', qualifiedBranch);
  developing.put('Branch__c', developingBranch);
}

List<Student__c> studentsToInsert = new List<Student__c>();
List<Student__c> studentsToUpdate = new List<Student__c>();
for (Student__c student : new List<Student__c>{ qualified, developing }) {
  if (student.Id == null) {
    studentsToInsert.add(student);
  } else {
    studentsToUpdate.add(student);
  }
}
if (!studentsToInsert.isEmpty()) {
  insert studentsToInsert;
}
if (!studentsToUpdate.isEmpty()) {
  update studentsToUpdate;
}

Map<String, Skill__c> existingSkills = new Map<String, Skill__c>();
Set<Id> demoStudentIds = new Set<Id>{ qualified.Id, developing.Id };
for (Skill__c existingSkill : [
  SELECT Id, Name, Student__c
  FROM Skill__c
  WHERE Student__c IN :demoStudentIds
]) {
  existingSkills.put(
    String.valueOf(existingSkill.Student__c) + '|' + existingSkill.Name,
    existingSkill
  );
}
List<Skill__c> skillsToInsert = new List<Skill__c>();
List<Skill__c> desiredSkills = new List<Skill__c>{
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
for (Skill__c skill : desiredSkills) {
  String key = String.valueOf(skill.Student__c) + '|' + skill.Name;
  if (!existingSkills.containsKey(key)) {
    skillsToInsert.add(skill);
  }
}
if (!skillsToInsert.isEmpty()) {
  insert skillsToInsert;
}

Company__c company;
List<Company__c> companies = [
  SELECT Id
  FROM Company__c
  WHERE Name = 'Bridge Labs'
  LIMIT 1
];
if (companies.isEmpty()) {
  company = new Company__c(
    Name = 'Bridge Labs',
    Industry__c = 'Technology',
    Location__c = 'Hyderabad'
  );
  insert company;
} else {
  company = companies[0];
}

Map<String, Job__c> existingJobs = new Map<String, Job__c>();
for (Job__c existingJob : [
  SELECT Id, Name
  FROM Job__c
  WHERE Name IN ('Junior Software Developer', 'Web Development Intern')
]) {
  existingJobs.put(existingJob.Name, existingJob);
}
List<Job__c> desiredJobs = new List<Job__c>{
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
List<Job__c> jobsToInsert = new List<Job__c>();
List<Job__c> jobsToUpdate = new List<Job__c>();
for (Job__c job : desiredJobs) {
  Job__c existingJob = existingJobs.get(job.Name);
  if (existingJob == null) {
    jobsToInsert.add(job);
  } else {
    job.Id = existingJob.Id;
    jobsToUpdate.add(job);
  }
}
if (!jobsToInsert.isEmpty()) {
  insert jobsToInsert;
}
if (!jobsToUpdate.isEmpty()) {
  update jobsToUpdate;
}
System.debug('Skill Bridge demo records are ready.');
