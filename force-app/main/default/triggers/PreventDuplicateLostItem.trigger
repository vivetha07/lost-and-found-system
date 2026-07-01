trigger PreventDuplicateLostItem on Lost_Found_Item__c (before insert) {

    for(Lost_Found_Item__c newItem : Trigger.new) {

        if(newItem.Status__c == 'Lost') {

            List<Lost_Found_Item__c> existingItems = [
                SELECT Id 
                FROM Lost_Found_Item__c 
                WHERE Name = :newItem.Name
                AND Status__c = 'Lost'
            ];

            if(!existingItems.isEmpty()) {
                newItem.addError('This item is already reported as Lost.');
            }
        }
    }
}