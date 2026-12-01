@IsTest
private class NewCoverageTestClass6Test {
    @IsTest
    static void testCalculate() {
        Test.startTest();
        Integer result = NewCoverageTestClass6.calculate();
        Test.stopTest();
        System.assertEquals(16, result);
    }

    @IsTest
    static void testGetMessage() {
        Test.startTest();
        String result = NewCoverageTestClass6.getMessage();
        Test.stopTest();
        System.assertEquals('New Coverage Test Class 6', result);
    }
}