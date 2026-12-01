@isTest
public class TestDataFactory {
    public static Account createAccount() {
        // Get picklist values dynamically
        List<Schema.PicklistEntry> values = 
            Account.Service_Tier__c.getDescribe().getPicklistValues();

        String validValue;
        for (Schema.PicklistEntry entry : values) {
            if (entry.isActive()) {
                validValue = entry.getValue();
                break;
            }
        }

        Account acc = new Account(
            Name = 'Test Account ' + System.currentTimeMillis(),
            Service_Tier__c = validValue
        );

        insert acc;
        return acc;
    }
}