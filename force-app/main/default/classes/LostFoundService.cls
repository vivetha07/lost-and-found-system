public with sharing class LostFoundService {

    @AuraEnabled
    public static void matchLostAndFound(Lost_Found_Item__c newItem) {
        if(newItem.Status__c == 'Found') {
            List<Lost_Found_Item__c> lostItems = [
                SELECT Id, Name, Item_Type__c, Description__c, Status__c
                FROM Lost_Found_Item__c
                WHERE Status__c = 'Lost' AND Item_Type__c = :newItem.Item_Type__c
            ];

            for(Lost_Found_Item__c lostItem : lostItems) {
                if(lostItem.Description__c.contains(newItem.Description__c) || newItem.Description__c.contains(lostItem.Description__c)) {
                    lostItem.Status__c = 'Claimed';
                    newItem.Status__c = 'Claimed';
                    update lostItem;
                    update newItem;

                    // Notification email
                    Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
                    mail.setToAddresses(new List<String>{ 'student@example.com' }); // Replace with Claimant email
                    mail.setSubject('Your Lost Item Has Been Found!');
                    mail.setPlainTextBody('Your lost item "' + lostItem.Name + '" has been found.');
                    Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{mail});
                    break;
                }
            }
        }
    }
}