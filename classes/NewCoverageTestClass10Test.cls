@IsTest
private class NewCoverageTestClass10Test {
    @IsTest
    static void testCalculate() {
        Test.startTest();
        Integer result = NewCoverageTestClass10.calculate();
        Test.stopTest();
        System.assertEquals(20, result);
    }

    @IsTest
    static void testGetMessage() {
        Test.startTest();
        String result = NewCoverageTestClass10.getMessage();
        Test.stopTest();
        System.assertEquals('New Coverage Test Class 10', result);
    }
}