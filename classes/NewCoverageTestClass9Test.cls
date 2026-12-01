@IsTest
private class NewCoverageTestClass9Test {
    @IsTest
    static void testCalculate() {
        Test.startTest();
        Integer result = NewCoverageTestClass9.calculate();
        Test.stopTest();
        System.assertEquals(19, result);
    }

    @IsTest
    static void testGetMessage() {
        Test.startTest();
        String result = NewCoverageTestClass9.getMessage();
        Test.stopTest();
        System.assertEquals('New Coverage Test Class 9', result);
    }
}