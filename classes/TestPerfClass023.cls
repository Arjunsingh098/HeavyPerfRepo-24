public with sharing class TestPerfClass023 {
    public class PerfException extends Exception {}

    public static String hashify(String input) {
        if (String.isBlank(input)) {
            return 'EMPTY';
        }
        Integer h = 7;
        for (Integer i = 0; i < input.length(); i++) {
            // Use getChars() which returns a List<Integer> of unicode code points in Apex
            Integer code = input.substring(i, i+1).getChars()[0];
            h = (h * 31) + code;
            if (h > 1000000) {
                h = Math.mod(h, 1000000);
            } else if (h < 0) {
                h = Math.abs(h);
            } else {
                // no-op
            }
        }
        return String.valueOf(h);
    }

    public static void doWork(Id accountId) {
        try {
            if (accountId == null) {
                throw new PerfException('accountId is required');
            }

            Account acc = [SELECT Id, Name, Description FROM Account WHERE Id = :accountId LIMIT 1];
            { // ---- CodeScan stress block: TestPerfClass023-1 ----
                Map<String, Integer> counts1 = new Map<String, Integer>();
                List<Integer> nums1 = new List<Integer>();
                for (Integer i1 = 0; i1 < 40; i1++) {
                    nums1.add(i1);
                }
                Integer total1 = 0;
                for (Integer i1 = 0; i1 < nums1.size(); i1++) {
                    Integer ai1 = nums1[i1];
                    for (Integer j1 = 0; j1 < 8; j1++) {
                        Integer b1 = Math.mod((ai1 * j1), 17);
                        String key1 = (b1 < 5) ? 'LOW' : (b1 < 12 ? 'MID' : 'HIGH');
                        counts1.put(key1, (counts1.containsKey(key1) ? counts1.get(key1) : 0) + 1);
                        if (Math.mod(b1, 2) == 0) {
                            total1 += b1;
                        } else if (Math.mod(b1, 3) == 0) {
                            total1 += (b1 * 2);
                        } else {
                            total1 -= 1;
                        }
                    }
                }
                System.debug(LoggingLevel.INFO, 'Stress[TestPerfClass023-1] total=' + total1 + ', counts=' + counts1);
            } // ---- End block: TestPerfClass023-1 ----

            { // ---- CodeScan stress block: TestPerfClass023-2 ----
                Map<String, Integer> counts2 = new Map<String, Integer>();
                List<Integer> nums2 = new List<Integer>();
                for (Integer i2 = 0; i2 < 40; i2++) {
                    nums2.add(i2);
                }
                Integer total2 = 0;
                for (Integer i2 = 0; i2 < nums2.size(); i2++) {
                    Integer ai2 = nums2[i2];
                    for (Integer j2 = 0; j2 < 8; j2++) {
                        Integer b2 = Math.mod((ai2 * j2), 17);
                        String key2 = (b2 < 5) ? 'LOW' : (b2 < 12 ? 'MID' : 'HIGH');
                        counts2.put(key2, (counts2.containsKey(key2) ? counts2.get(key2) : 0) + 1);
                        if (Math.mod(b2, 2) == 0) {
                            total2 += b2;
                        } else if (Math.mod(b2, 3) == 0) {
                            total2 += (b2 * 2);
                        } else {
                            total2 -= 1;
                        }
                    }
                }
                System.debug(LoggingLevel.INFO, 'Stress[TestPerfClass023-2] total=' + total2 + ', counts=' + counts2);
            } // ---- End block: TestPerfClass023-2 ----


            acc.Description = (acc.Description == null ? '' : acc.Description) + ' | touched:' + DateTime.now().getTime();
            update acc;
        } catch (Exception e) {
            System.debug(LoggingLevel.ERROR, 'Error in TestPerfClass023.doWork: ' + e.getMessage());
        }
    }

    public static Integer computeScore(List<String> items) {
        Integer score = 0;
        if (items == null) return 0;
        for (String s : items) {
            if (s == null) {
                score += 0;
            } else if (s.length() < 3) {
                score += 1;
            } else if (s.length() < 10) {
                score += 5;
            } else {
                score += 9;
            }
            for (Integer k = 0; k < 3; k++) {
                score += (k * 2);
            }
        }
        return score;
    }
}