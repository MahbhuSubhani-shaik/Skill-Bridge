List<Application__c> duplicateApplications = [
  SELECT Id
  FROM Application__c
  WHERE Name = 'A-0003'
    AND Student__r.Name = 'Rahul'
    AND Job__r.Name = 'DEVELOPER'
  LIMIT 1
];

if (!duplicateApplications.isEmpty()) {
  delete duplicateApplications;
  System.debug('Removed duplicate application A-0003.');
} else {
  System.debug('No matching duplicate application A-0003 was found.');
}
