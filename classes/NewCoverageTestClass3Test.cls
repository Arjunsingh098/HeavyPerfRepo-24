@IsTest
private class NewCoverageTestClass3Test {
    @IsTest
    static void testCalculate() {
        Test.startTest();
        Integer result = NewCoverageTestClass3.calculate();
        Test.stopTest();
        System.assertEquals(13, result);
    }

    @IsTest
    static void testGetMessage() {
        Test.startTest();
        String result = NewCoverageTestClass3.getMessage();
        Test.stopTest();
        System.assertEquals('New Coverage Test Class 3', result);
    }
}