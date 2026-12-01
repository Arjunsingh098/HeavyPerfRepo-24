@IsTest
public class ContainerSep2Test {

    @IsTest
    static void testAddNumbers() {
        Integer result = ContainerSep2.addNumbers(10, 20);

        System.assertEquals(30, result);
    }

    @IsTest
    static void testGetMessage() {
        String result = ContainerSep2.getMessage('AutoRABIT');

        System.assertEquals('Hello AutoRABIT', result);
    }
}