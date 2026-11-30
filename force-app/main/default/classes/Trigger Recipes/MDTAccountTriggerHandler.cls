/**
 * @description This is a simple trigger handler class for Account that is used
 * to demonstrate the custom metadata trigger handler approach to multiple
 * trigger handler classes ordered by and controlled by custom metadata.
 *
 * @see MetadataTriggerHandler
 */
public with sharing class MDTAccountTriggerHandler extends TriggerHandler {
    override public void beforeUpdate() {
        for (Account acct : (List<Account>) Trigger.new) {
            Acct.BillingState = 'IN';
        }
    }

    override public void afterUpdate() {
        List<Account> toUpdate = new List<Account>();
        for (Account acct : (List<Account>) Trigger.new) {
            toUpdate.add(
                new Account(Id = acct.Id, Description = acct.BillingState)
            );
        }
        update toUpdate;
    }
}
