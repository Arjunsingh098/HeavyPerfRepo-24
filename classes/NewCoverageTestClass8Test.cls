@IsTest
private class NewCoverageTestClass8Test {
    @IsTest
    static void testCalculate() {
        Test.startTest();
        Integer result = NewCoverageTestClass8.calculate();
        Test.stopTest();
        System.assertEquals(18, result);
    }

    @IsTest
    static void testGetMessage() {
        Test.startTest();
        String result = NewCoverageTestClass8.getMessage();
        Test.stopTest();
        System.assertEquals('New Coverage Test Class 8', result);
    }
}