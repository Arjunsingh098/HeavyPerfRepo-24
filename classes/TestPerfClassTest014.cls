@IsTest
private class TestPerfClassTest014 {
    @IsTest
    static void testFlow() {
        List<Account> accs = new List<Account>();
        for (Integer i = 0; i < 5; i++) {
            accs.add(new Account(Name='PerfAcc-' + i, Description='seed'));
        }
        Test.startTest();
        insert accs;

        for (Account acc : accs) {
            acc.Description = acc.Description + ' | upd';
        }
        update accs;

        Integer s = TestPerfClass005.computeScore(new List<String>{'a','bbbb','cccccccccc'});
        System.assert(s > 0);

        String h = TestPerfClass005.hashify('hello-world');
        System.assertNotEquals(null, h);

        Test.stopTest();
    }
}