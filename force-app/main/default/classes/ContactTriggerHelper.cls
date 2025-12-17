public with sharing class ContactTriggerHelper {
    // When a contact is inserted
	// if DummyJSON_Id__c is null, generate a random number between 0 and 100 and set this as the contact's DummyJSON_Id__c value
    public static void generateRandomNumber(List<Contact> contacts) {
        Integer randomNum = (Integer) Math.floor(Math.random() * 100) + 1;
        if (!contacts.isEmpty()) {
            for (Contact cont : contacts) {
                if (cont.DummyJSON_Id__c == null) {
                    cont.DummyJSON_Id__c = string.valueOf(randomNum);
                }
            }
        }
    }

	//When a contact is inserted - after insert
	// if DummyJSON_Id__c is less than or equal to 100, call the getDummyJSONUserFromId API
    public static void updateContactLessThanOneHundred(List<Contact> contacts) {
        // List to use to run queueable
        List<Contact> contactsToGetDummyJSONUser = new List<Contact>();

        for (Contact cont : contacts) {
            if (Integer.valueOf(cont.DummyJSON_Id__c) <= 100) {
                contactsToGetDummyJSONUser.add(cont);
            }
        }
        if (!contactsToGetDummyJSONUser.isEmpty()) {
            DummyJSONCalloutQueueable queueJob = new DummyJSONCalloutQueueable(contactsToGetDummyJSONUser);
            System.enqueueJob(queueJob);
        }
    }
    
    
	//When a contact is updated
	// if DummyJSON_Id__c is greater than 100, call the postCreateDummyJSONUser API
    Public static void updateContactGreaterThanOneHundred(List<Contact> contacts) {
        List<Contact> contactsToPostDummyJSONUser = new List<Contact>();

        for (Contact cont : contacts) {
            if (Integer.valueOf(cont.DummyJSON_Id__c) > 100 && cont.Description != 'updated') {
                contactsToPostDummyJSONUser.add(cont);
            }
        }
        if (!contactsToPostDummyJSONUser.isEmpty()) {
            DummyJSONCalloutPostQueueable postJob = new DummyJSONCalloutPostQueueable(contactsToPostDummyJSONUser);
            System.enqueueJob(postJob);
        }
    }
}