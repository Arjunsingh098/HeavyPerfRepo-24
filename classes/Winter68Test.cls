@isTest
public class Winter68Test {

    @isTest
    static void testWinterMessageWithName() {
        Test.startTest();

        String result = Winter68.getWinterMessage('Arjun');

        Test.stopTest();

        System.assertEquals(
            'Welcome to Winter, Arjun!',
            result
        );
    }

    @isTest
    static void testWinterMessageWithoutName() {
        Test.startTest();

        String result = Winter68.getWinterMessage(null);

        Test.stopTest();

        System.assertEquals(
            'Welcome to Winter!',
            result
        );
    }

    @isTest
    static void testAddNumbers() {
        Test.startTest();

        Integer result = Winter68.addNumbers(10, 20);

        Test.stopTest();

        System.assertEquals(30, result);
    }

    @isTest
    static void testAddNumbersWithNull() {
        Integer result = Winter68.addNumbers(null, 20);

        System.assertEquals(0, result);
    }
}