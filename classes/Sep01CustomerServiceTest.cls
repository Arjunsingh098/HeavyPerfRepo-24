@IsTest
public class Sep01CustomerServiceTest {

    @IsTest
    static void testCreateAccount() {

        Test.startTest();

        Account acc =
            Sep01CustomerService.createAccount('Sep01 Test Account');

        Test.stopTest();

        System.assertNotEquals(null, acc.Id);
        System.assertEquals('Sep01 Test Account', acc.Name);

        Account savedAccount =
            Sep01CustomerService.getAccount(acc.Id);

        System.assertEquals(
            'Sep01 Test Account',
            savedAccount.Name
        );
    }

    @IsTest
    static void testEmptyAccountName() {

        Boolean exceptionThrown = false;

        try {
            Sep01CustomerService.createAccount('');
        } catch (IllegalArgumentException e) {
            exceptionThrown = true;
        }

        System.assertEquals(true, exceptionThrown);
    }
}