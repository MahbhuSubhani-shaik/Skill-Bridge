@IsTest
public class SkillBridgeTestData {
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
