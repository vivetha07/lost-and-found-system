public with sharing class LostFoundDashboardController {

    @AuraEnabled(cacheable=true)
    public static Map<String, Integer> getDashboardCounts() {

        Map<String, Integer> counts = new Map<String, Integer>();

        Integer totalItems = [SELECT COUNT() FROM Lost_Found_Item__c];
        Integer lostItems = [SELECT COUNT() FROM Lost_Found_Item__c WHERE Status__c = 'LOST'];
        Integer foundItems = [SELECT COUNT() FROM Lost_Found_Item__c WHERE Status__c = 'FOUND'];
        Integer claimedItems = [SELECT COUNT() FROM Lost_Found_Item__c WHERE Status__c = 'CLAIMED'];

        counts.put('total', totalItems);
        counts.put('lost', lostItems);
        counts.put('found', foundItems);
        counts.put('claimed', claimedItems);

        return counts;
    }
}