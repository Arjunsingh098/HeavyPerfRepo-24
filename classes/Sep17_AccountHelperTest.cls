@IsTest
public class Sep17_AccountHelperTest {
    
    @IsTest
    static void testGetAccountNameUpperCase() {
        
        Account acc = new Account(
            Name = 'Test Account'
        );
        
        String result = Sep17_AccountHelper.getAccountNameUpperCase(acc);
        
        System.assertEquals(
            'TEST ACCOUNT',
            result,
            'Account name should be converted to uppercase'
        );
    }
    
    @IsTest
    static void testNullAccount() {
        
        String result = Sep17_AccountHelper.getAccountNameUpperCase(null);
        
        System.assertEquals(
            null,
            result,
            'Result should be null for null Account'
        );
    }
}