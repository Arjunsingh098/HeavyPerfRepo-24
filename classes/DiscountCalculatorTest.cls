@IsTest
private class DiscountCalculatorTest {

    @IsTest
    static void testPremiumDiscount() {

        Decimal discount =
            DiscountCalculator.calculateDiscount(1000, 'Premium');

        System.assertEquals(200, discount);
    }

    @IsTest
    static void testStandardDiscount() {

        Decimal discount =
            DiscountCalculator.calculateDiscount(1000, 'Standard');

        System.assertEquals(100, discount);
    }

    @IsTest
    static void testDefaultDiscount() {

        Decimal discount =
            DiscountCalculator.calculateDiscount(1000, 'Basic');

        System.assertEquals(50, discount);
    }

    @IsTest
    static void testInvalidAmount() {

        Decimal discount =
            DiscountCalculator.calculateDiscount(-100, 'Premium');

        System.assertEquals(0, discount);
    }

    @IsTest
    static void testNullAmount() {

        Decimal discount =
            DiscountCalculator.calculateDiscount(null, 'Premium');

        System.assertEquals(0, discount);
    }

    @IsTest
    static void testFreeShippingEligible() {

        System.assertEquals(
            true,
            DiscountCalculator.isEligibleForFreeShipping(150)
        );
    }

    @IsTest
    static void testFreeShippingNotEligible() {

        System.assertEquals(
            false,
            DiscountCalculator.isEligibleForFreeShipping(50)
        );
    }
}