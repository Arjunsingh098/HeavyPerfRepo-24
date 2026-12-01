@IsTest
public class Sep21Test {
    
    @IsTest
    static void testGetMessage() {
        Test.startTest();
        
        String result = Sep21.getMessage();
        //check
        
        Test.stopTest();
        
        System.assertEquals(
            'Hello from Sep21 Apex Class',
            result,
            'The message should match the expected value.'
        );
    }
}