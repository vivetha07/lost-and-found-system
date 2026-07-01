public with sharing class LostFoundDashboardService {

    @AuraEnabled(cacheable=true)
    public static Map<String, List<Lost_Found_Item__c>> getDashboardItems() {

        List<Lost_Found_Item__c> items = [
            SELECT Id, Name, Description__c, Location__c, Status__c
            FROM Lost_Found_Item__c
        ];

        List<Lost_Found_Item__c> lostItems = new List<Lost_Found_Item__c>();
        List<Lost_Found_Item__c> foundItems = new List<Lost_Found_Item__c>();

        for(Lost_Found_Item__c item : items){
            if(item.Status__c == 'Lost'){
                lostItems.add(item);
            }
            else if(item.Status__c == 'Found'){
                foundItems.add(item);
            }
        }

        Map<String, List<Lost_Found_Item__c>> result = new Map<String, List<Lost_Found_Item__c>>();
        result.put('lost', lostItems);
        result.put('found', foundItems);

        return result;
    }
}