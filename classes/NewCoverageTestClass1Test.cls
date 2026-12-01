@IsTest
private class NewCoverageTestClass1Test {
    @IsTest
    static void testCalculate() {
        Test.startTest();
        Integer result = NewCoverageTestClass1.calculate();
        Test.stopTest();
        System.assertEquals(11, result);
    }

    @IsTest
    static void testGetMessage() {
        Test.startTest();
        String result = NewCoverageTestClass1.getMessage();
        Test.stopTest();
        System.assertEquals('New Coverage Test Class 1', result);
    }
}