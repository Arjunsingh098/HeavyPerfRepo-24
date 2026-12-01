@isTest
private class OrderServiceTest {
    @isTest
    static void testProcessOrder() {
        Account acc = TestDataFactory.createAccount();
        String result = OrderService.processOrder(acc.Id);
        System.assert(result.contains('Processed'));
    }
}