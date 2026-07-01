trigger ClaimRequestTrigger on Claim_Request__c (after update) {

    List<Lost_Found_Item__c> itemsToUpdate = new List<Lost_Found_Item__c>();

    for(Claim_Request__c cr : Trigger.new){

        Claim_Request__c oldCR = Trigger.oldMap.get(cr.Id);

        if(cr.Claim_Status__c == 'Approved' && oldCR.Claim_Status__c != 'Approved'){

            Lost_Found_Item__c item = new Lost_Found_Item__c(
                Id = cr.Item__c,
                Status__c = 'Claimed'
            );

            itemsToUpdate.add(item);
        }
    }

    if(!itemsToUpdate.isEmpty()){
        update itemsToUpdate;
    }
}