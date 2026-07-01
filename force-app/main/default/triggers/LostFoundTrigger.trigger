trigger LostFoundTrigger on Lost_Found_Item__c (after insert) {
    for(Lost_Found_Item__c item : Trigger.New) {
        LostFoundService.matchLostAndFound(item);
    }
}