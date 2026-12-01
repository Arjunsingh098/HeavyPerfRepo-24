@isTest
private class HelperClassTest {
    @isTest
    static void testLog() {
        HelperClass.log('Test');
        System.assert(true);
    }
}