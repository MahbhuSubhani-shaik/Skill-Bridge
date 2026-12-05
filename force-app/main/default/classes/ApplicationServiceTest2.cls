@IsTest
private class ApplicationServiceTest2 {
  @IsTest
  static void testMissingIds() {
    try {
      ApplicationService.applyForJob(null, null);
      System.assert(false, 'Expected an exception');
    } catch (AuraHandledException e) {
      System.assertNotEquals(null, e);
    }
  }
}
