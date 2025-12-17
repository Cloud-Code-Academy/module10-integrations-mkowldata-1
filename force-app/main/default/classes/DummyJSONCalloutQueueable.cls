public with sharing class DummyJSONCalloutQueueable implements Queueable, Database.AllowsCallouts {
	
	private List<Contact> contactsToProcess;
    
    public DummyJSONCalloutQueueable(List<Contact> contacts) {
        this.contactsToProcess = contacts;
    }
    
    public void execute(QueueableContext qc) {
		for (Contact cont : contactsToProcess) {
			String dummyUserId = cont.DummyJSON_Id__c;

		DummyJSONCallout.getDummyJSONUserFromId(dummyUserId);
		}
	}
}