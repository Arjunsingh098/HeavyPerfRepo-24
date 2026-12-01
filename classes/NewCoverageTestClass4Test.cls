@IsTest
private class NewCoverageTestClass4Test {
    @IsTest
    static void testCalculate() {
        Test.startTest();
        Integer result = NewCoverageTestClass4.calculate();
        Test.stopTest();
        System.assertEquals(14, result);
    }

    @IsTest
    static void testGetMessage() {
        Test.startTest();
        String result = NewCoverageTestClass4.getMessage();
        Test.stopTest();
        System.assertEquals('New Coverage Test Class 4', result);
    }
}