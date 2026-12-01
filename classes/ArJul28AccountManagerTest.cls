@IsTest
private class ArJul28AccountManagerTest {

    @TestSetup
    static void createData() {

        List<Account> accounts = new List<Account>();

        for (Integer i = 1; i <= 10; i++) {
            accounts.add(new Account(
                Name = 'Setup Account ' + i,
                Phone = '88888888' + i,
                Website = 'https://setup' + i + '.com',
                AccountNumber = 'SET' + i
            ));
        }

        insert accounts;
    }

    @IsTest
    static void testCreateSampleAccounts() {

        Test.startTest();

        List<Account> result =
            ArJul28AccountManager.createSampleAccounts(5);

        Test.stopTest();

        System.assertEquals(5, result.size());

        Integer total =
            [SELECT COUNT()
             FROM Account
             WHERE Name LIKE 'ArJul28 Account%'];

        System.assertEquals(5, total);
    }

    @IsTest
    static void testGetAccounts() {

        Test.startTest();

        List<Account> accounts =
            ArJul28AccountManager.getAccounts();

        Test.stopTest();

        System.assert(accounts.size() > 0);

        for (Account acc : accounts) {
            System.assertNotEquals(null, acc.Name);
        }
    }

    @IsTest
    static void testGetAccountSummaries() {

        Test.startTest();

        List<ArJul28AccountManager.AccountSummary> summaries =
            ArJul28AccountManager.getAccountSummaries();

        Test.stopTest();

        System.assert(summaries.size() > 0);

        for (ArJul28AccountManager.AccountSummary s : summaries) {
            System.assertNotEquals(null, s.accountId);
            System.assert(s.nameLength > 0);
        }
    }

    @IsTest
    static void testUpdatePhoneNumbers() {

        Test.startTest();

        Integer updated =
            ArJul28AccountManager.updatePhoneNumbers('1234567890');

        Test.stopTest();

        System.assert(updated > 0);

        for (Account acc :
            [SELECT Phone FROM Account LIMIT 5]) {

            System.assertEquals('1234567890', acc.Phone);
        }
    }

    @IsTest
    static void testDeleteAccountsByPrefix() {

        List<Account> deleteAccounts = new List<Account>();

        for (Integer i = 1; i <= 4; i++) {
            deleteAccounts.add(new Account(
                Name = 'DeleteMe ' + i
            ));
        }

        insert deleteAccounts;

        Test.startTest();

        Integer deleted =
            ArJul28AccountManager.deleteAccountsByPrefix('DeleteMe');

        Test.stopTest();

        System.assertEquals(4, deleted);

        Integer remaining =
            [SELECT COUNT()
             FROM Account
             WHERE Name LIKE 'DeleteMe%'];

        System.assertEquals(0, remaining);
    }

    @IsTest
    static void testZeroRecordCreation() {

        Test.startTest();

        List<Account> accounts =
            ArJul28AccountManager.createSampleAccounts(0);

        Test.stopTest();

        System.assertEquals(0, accounts.size());
    }
}