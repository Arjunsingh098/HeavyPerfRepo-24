@IsTest
private class NewCoverageTestClass5Test {
    @IsTest
    static void testCalculate() {
        Test.startTest();
        Integer result = NewCoverageTestClass5.calculate();
        Test.stopTest();
        System.assertEquals(15, result);
    }

    @IsTest
    static void testGetMessage() {
        Test.startTest();
        String result = NewCoverageTestClass5.getMessage();
        Test.stopTest();
        System.assertEquals('New Coverage Test Class 5', result);
    }
}