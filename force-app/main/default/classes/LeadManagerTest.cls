@IsTest
private class LeadManagerTest {
    @IsTest
    static void createsAndRetrievesLead() {
        Test.startTest();
        Lead createdLead = LeadManager.createLead(
            'Ada',
            'Lovelace',
            'Analytical Engines',
            'ada@example.com'
        );
        Lead retrievedLead = LeadManager.getLead(createdLead.Id);
        Test.stopTest();

        System.assertNotEquals(null, createdLead.Id, 'The lead should be created.');
        System.assertEquals('Ada', retrievedLead.FirstName);
        System.assertEquals('Lovelace', retrievedLead.LastName);
        System.assertEquals('Analytical Engines', retrievedLead.Company);
        System.assertEquals('ada@example.com', retrievedLead.Email);
    }

    @IsTest
    static void updatesLead() {
        Lead existingLead = new Lead(
            LastName = 'Hopper',
            Company = 'Navy'
        );
        insert existingLead;

        Test.startTest();
        Lead updatedLead = LeadManager.updateLead(
            existingLead.Id,
            'Grace',
            'Hopper',
            'US Navy',
            'grace@example.com'
        );
        Test.stopTest();

        System.assertEquals('Grace', updatedLead.FirstName);
        System.assertEquals('Hopper', updatedLead.LastName);
        System.assertEquals('US Navy', updatedLead.Company);
        System.assertEquals('grace@example.com', updatedLead.Email);
    }

    @IsTest
    static void rejectsMissingRequiredFields() {
        Boolean exceptionThrown = false;

        try {
            LeadManager.createLead('Ada', '', 'Analytical Engines', 'ada@example.com');
        } catch (AuraHandledException exceptionToHandle) {
            exceptionThrown = true;
        }

        System.assert(exceptionThrown, 'A blank last name should be rejected.');
    }

    @IsTest
    static void rejectsMissingLeadId() {
        Boolean exceptionThrown = false;

        try {
            LeadManager.getLead(null);
        } catch (AuraHandledException exceptionToHandle) {
            exceptionThrown = true;
        }

        System.assert(exceptionThrown, 'A missing lead ID should be rejected.');
    }
}
