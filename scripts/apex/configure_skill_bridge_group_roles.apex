Map<String, Group> groupsByName = new Map<String, Group>();
for (Group projectGroup : [
  SELECT Id, DeveloperName
  FROM Group
  WHERE Type = 'Regular'
    AND DeveloperName IN (
      'Skill_Bridge_Coordinators',
      'Skill_Bridge_Employer_Specialists',
      'Skill_Bridge_Managers',
      'Skill_Bridge_Regional_Team',
      'Skill_Bridge_Student_Specialists'
    )
]) {
  groupsByName.put(projectGroup.DeveloperName, projectGroup);
}

Map<String, UserRole> rolesByName = new Map<String, UserRole>();
for (UserRole projectRole : [
  SELECT Id, DeveloperName
  FROM UserRole
  WHERE DeveloperName IN (
    'SkillBridge_Executive_Approver',
    'SkillBridge_Regional_Placement_Manager',
    'SkillBridge_Placement_Manager',
    'SkillBridge_Placement_Coordinator',
    'SkillBridge_Student_Specialist',
    'SkillBridge_Employer_Specialist'
  )
]) {
  rolesByName.put(projectRole.DeveloperName, projectRole);
}

Map<String, List<String>> roleMemberships = new Map<String, List<String>>{
  'Skill_Bridge_Coordinators' => new List<String>{
    'SkillBridge_Placement_Coordinator',
    'SkillBridge_Student_Specialist',
    'SkillBridge_Employer_Specialist'
  },
  'Skill_Bridge_Employer_Specialists' => new List<String>{
    'SkillBridge_Employer_Specialist'
  },
  'Skill_Bridge_Managers' => new List<String>{
    'SkillBridge_Executive_Approver',
    'SkillBridge_Regional_Placement_Manager',
    'SkillBridge_Placement_Manager'
  },
  'Skill_Bridge_Regional_Team' => new List<String>{
    'SkillBridge_Regional_Placement_Manager'
  },
  'Skill_Bridge_Student_Specialists' => new List<String>{
    'SkillBridge_Student_Specialist'
  }
};

Set<Id> groupIds = new Set<Id>();
Set<Id> roleIds = new Set<Id>();
for (String groupName : roleMemberships.keySet()) {
  if (groupsByName.containsKey(groupName)) {
    groupIds.add(groupsByName.get(groupName).Id);
  }
  for (String roleName : roleMemberships.get(groupName)) {
    if (rolesByName.containsKey(roleName)) {
      roleIds.add(rolesByName.get(roleName).Id);
    }
  }
}

Map<String, Group> roleGroupsByName = new Map<String, Group>();
for (Group roleGroup : [
  SELECT Id, DeveloperName, RelatedId
  FROM Group
  WHERE Type = 'Role' AND RelatedId IN :roleIds
]) {
  roleGroupsByName.put(roleGroup.DeveloperName, roleGroup);
}

Set<Id> roleGroupIds = new Set<Id>();
for (Group roleGroup : roleGroupsByName.values()) {
  roleGroupIds.add(roleGroup.Id);
}

Set<String> existingMemberships = new Set<String>();
for (GroupMember existingMember : [
  SELECT GroupId, UserOrGroupId
  FROM GroupMember
  WHERE GroupId IN :groupIds AND UserOrGroupId IN :roleGroupIds
]) {
  existingMemberships.add(
    String.valueOf(existingMember.GroupId) + ':' +
    String.valueOf(existingMember.UserOrGroupId)
  );
}

List<GroupMember> additions = new List<GroupMember>();
for (String groupName : roleMemberships.keySet()) {
  Group projectGroup = groupsByName.get(groupName);
  if (projectGroup == null) {
    continue;
  }
  for (String roleName : roleMemberships.get(groupName)) {
    Group roleGroup = roleGroupsByName.get(roleName);
    if (roleGroup == null) {
      continue;
    }
    String membershipKey = String.valueOf(projectGroup.Id) + ':' + String.valueOf(roleGroup.Id);
    if (!existingMemberships.contains(membershipKey)) {
      additions.add(
        new GroupMember(GroupId = projectGroup.Id, UserOrGroupId = roleGroup.Id)
      );
    }
  }
}

if (!additions.isEmpty()) {
  insert additions;
}
System.debug('Added ' + additions.size() + ' Skill Bridge role/group membership(s).');
