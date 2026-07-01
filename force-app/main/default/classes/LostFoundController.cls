public with sharing class LostFoundController {

    @AuraEnabled(cacheable=true)
    public static List<Lost_Found_Item__c> getItems(String searchKey, String statusFilter){

        String key = '%' + searchKey + '%';

        if(String.isBlank(searchKey)){
            key = '%';
        }

        if(String.isBlank(statusFilter)){

            return [
                SELECT Id,
                       Name,
                       Item_Type__c,
                       Location__c,
                       Description__c,
                       Date_Lost_Found__c,
                       Status__c
                FROM Lost_Found_Item__c
                WHERE Name LIKE :key
                ORDER BY CreatedDate DESC
            ];

        }else{

            return [
                SELECT Id,
                       Name,
                       Item_Type__c,
                       Location__c,
                       Description__c,
                       Date_Lost_Found__c,
                       Status__c
                FROM Lost_Found_Item__c
                WHERE Name LIKE :key
                AND Status__c = :statusFilter
                ORDER BY CreatedDate DESC
            ];
        }
    }
}