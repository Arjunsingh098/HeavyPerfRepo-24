@IsTest
private class NewCoverageTestClass2Test {
    @IsTest
    static void testCalculate() {
        Test.startTest();
        Integer result = NewCoverageTestClass2.calculate();
        Test.stopTest();
        System.assertEquals(12, result);
    }

    @IsTest
    static void testGetMessage() {
        Test.startTest();
        String result = NewCoverageTestClass2.getMessage();
        Test.stopTest();
        System.assertEquals('New Coverage Test Class 2', result);
    }
}