# Salesforce Lead Management System

A beginner-friendly Salesforce DX project that creates, retrieves, and updates standard Salesforce Lead records using Apex.

## Features

- `LeadManager.createLead` creates a Lead and checks required fields.
- `LeadManager.getLead` retrieves a Lead by its record ID.
- `LeadManager.updateLead` updates a Lead's name, company, and email.
- The class uses `with sharing` and user-mode queries and DML to respect record access and field permissions.
- `LeadManagerTest` covers creating, retrieving, updating, and invalid input.

## Project structure

- `force-app/main/default/classes/` contains the Apex class, its test, and Salesforce metadata files.
- `config/project-scratch-def.json` defines a Developer Edition scratch org.
- `manifest/package.xml` lists the Apex classes for metadata deployment.
- `sfdx-project.json` identifies the Salesforce DX project and API version.

## Setup and deployment

1. Install Salesforce CLI (`sf`) and authenticate to a Salesforce org:

   ```sh
   sf org login web --alias lead-org --set-default
   ```

2. From this project folder, deploy the source:

   ```sh
   sf project deploy start --source-dir force-app
   ```

3. Run the Apex tests:

   ```sh
   sf apex run test --tests LeadManagerTest --result-format human --wait 10
   ```

To create a scratch org instead, first authenticate to a Dev Hub, then run:

```sh
sf org create scratch --definition-file config/project-scratch-def.json --alias lead-dev --set-default --duration-days 7
sf project deploy start --source-dir force-app
sf apex run test --tests LeadManagerTest --result-format human --wait 10
```

`LeadManager` methods use `@AuraEnabled`, so they can be called from Lightning components. The project includes no UI; it focuses on Apex and the standard Lead object.
