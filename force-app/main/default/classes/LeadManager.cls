public with sharing class LeadManager {
    @AuraEnabled
    public static Lead createLead(
        String firstName,
        String lastName,
        String company,
        String email
    ) {
        validateRequiredFields(lastName, company);

        Lead leadRecord = new Lead(
            FirstName = firstName,
            LastName = lastName,
            Company = company,
            Email = email
        );

        try {
            Database.insert(leadRecord, AccessLevel.USER_MODE);
            return leadRecord;
        } catch (DmlException exceptionToHandle) {
            throw new AuraHandledException(
                'Unable to create the lead: ' + exceptionToHandle.getDmlMessage(0)
            );
        }
    }

    @AuraEnabled(cacheable=true)
    public static Lead getLead(Id leadId) {
        if (leadId == null) {
            throw new AuraHandledException('A lead ID is required.');
        }

        List<Lead> leads;
        try {
            leads = [
                SELECT Id, FirstName, LastName, Company, Email
                FROM Lead
                WHERE Id = :leadId
                WITH USER_MODE
                LIMIT 1
            ];
        } catch (QueryException exceptionToHandle) {
            throw new AuraHandledException(
                'Unable to retrieve the lead. Check your access to Lead records and fields.'
            );
        }

        if (leads.isEmpty()) {
            throw new AuraHandledException(
                'Lead not found or you do not have access to it.'
            );
        }

        return leads[0];
    }

    @AuraEnabled
    public static Lead updateLead(
        Id leadId,
        String firstName,
        String lastName,
        String company,
        String email
    ) {
        if (leadId == null) {
            throw new AuraHandledException('A lead ID is required.');
        }
        validateRequiredFields(lastName, company);

        Lead leadRecord = getLead(leadId);
        leadRecord.FirstName = firstName;
        leadRecord.LastName = lastName;
        leadRecord.Company = company;
        leadRecord.Email = email;

        try {
            Database.update(leadRecord, AccessLevel.USER_MODE);
            return getLead(leadId);
        } catch (DmlException exceptionToHandle) {
            throw new AuraHandledException(
                'Unable to update the lead: ' + exceptionToHandle.getDmlMessage(0)
            );
        }
    }

    private static void validateRequiredFields(String lastName, String company) {
        if (String.isBlank(lastName)) {
            throw new AuraHandledException('Lead last name is required.');
        }
        if (String.isBlank(company)) {
            throw new AuraHandledException('Lead company is required.');
        }
    }
}
