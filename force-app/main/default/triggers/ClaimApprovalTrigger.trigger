trigger ClaimApprovalTrigger on Claim_Request__c (after update) {

    List<Lost_Found_Item__c> itemsToUpdate = new List<Lost_Found_Item__c>();

    for(Claim_Request__c cr : Trigger.new){

        if(cr.Claim_Status__c == 'Approved' && cr.Item__c != null){

            Lost_Found_Item__c item = new Lost_Found_Item__c(
                Id = cr.Item__c,
                Status__c = 'Claimed'
            );

            itemsToUpdate.add(item);
        }
    }

    if(itemsToUpdate.size() > 0){
        update itemsToUpdate;
    }
}