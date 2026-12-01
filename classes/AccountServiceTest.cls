@isTest
private class AccountServiceTest {
    @isTest
    static void testGetAccountName() {
        Account acc = TestDataFactory.createAccount();
        
        String name = AccountService.getAccountName(acc.Id);
        
        System.assertEquals(acc.Name, name);
    }
}