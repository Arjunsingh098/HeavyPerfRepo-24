@IsTest
private class NewCoverageTestClass7Test {
    @IsTest
    static void testCalculate() {
        Test.startTest();
        Integer result = NewCoverageTestClass7.calculate();
        Test.stopTest();
        System.assertEquals(17, result);
    }

    @IsTest
    static void testGetMessage() {
        Test.startTest();
        String result = NewCoverageTestClass7.getMessage();
        Test.stopTest();
        System.assertEquals('New Coverage Test Class 7', result);
    }
}