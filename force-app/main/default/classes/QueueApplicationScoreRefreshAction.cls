public with sharing class QueueApplicationScoreRefreshAction {
  @InvocableMethod(
    label='Refresh Skill Match Scores Asynchronously'
    description='Recalculates skill match scores for selected applications.'
  )
  public static void enqueue(List<Id> applicationIds) {
    if (applicationIds == null || applicationIds.isEmpty()) {
      return;
    }
    System.enqueueJob(
      new RefreshApplicationScoresQueueable(new Set<Id>(applicationIds))
    );
  }
}
