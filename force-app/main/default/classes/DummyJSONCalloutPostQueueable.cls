public with sharing class DummyJSONCalloutPostQueueable implements Queueable, Database.AllowsCallouts {
    private List<Contact> contactsToProcess;

    public DummyJSONCalloutPostQueueable(List<Contact> contacts) {
        this.contactsToProcess = contacts;
    }

    public void execute(QueueableContext qc) {
        for (Contact cont : contactsToProcess) {
            String contactId = cont.Id;

        DummyJSONCallout.postCreateDummyJSONUser(contactId);
        }
    }
}