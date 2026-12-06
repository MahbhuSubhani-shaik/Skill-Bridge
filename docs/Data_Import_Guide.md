# Skill Bridge data import guide

## Import keys

`Company__c.Integration_Key__c` and `Job__c.Integration_Key__c` are unique External ID fields. Use stable source-system identifiers; do not use a company or job display name as a key because names can change. `Student__c.Roll_Number__c` is the business identifier for student records.

The starter company CSV is [companies.csv](../data/import_templates/companies.csv). Replace the example row with approved source data before loading it. The sample uses a reserved example.com URL and is not a real employer.

## Bulk upsert with Salesforce CLI

From the project root, authorize the destination org and run:

```powershell
sf data upsert bulk --sobject Company__c --file data/import_templates/companies.csv --external-id Integration_Key__c --target-org SkillBridge --wait 10
```

The CSV must contain the external ID column and the Salesforce API names for the fields to load. Review the Bulk API result file for row-level errors. An upsert updates the one matching row or inserts a new row if the key is not present; duplicate keys in the source file must be resolved before loading. Salesforce's CLI documents that bulk upsert requires an external ID, and Salesforce's API returns an error if the same key matches multiple records ([CLI bulk upsert](https://developer.salesforce.com/docs/platform/sfdx-dev/guide/sfdx-dev-data-bulk.html), [upsert behavior](https://developer.salesforce.com/docs/platform/api-rest/guide/dome-upsert.html)).

## Data Loader / Import Wizard checklist

1. Export a backup of the target object and retain the export with the change record.
2. Clean the CSV: remove duplicate external keys, normalize picklist values, and check required fields and lookup references.
3. Choose **Upsert**, select `Company__c`, map `Integration_Key__c` as the matching field, and map remaining columns by API name.
4. Review success and error CSV files. Correct errors in a new CSV and rerun the upsert; don't blindly insert failed rows.
5. Query the external keys and compare row counts to the source file.

For Student and Application loads, preserve the required College/Student/Job relationships and use the object's valid Salesforce IDs or relationship External IDs. Never fabricate lookup IDs. Import Wizard is suited to guided, smaller imports; use Data Loader or Bulk API for repeatable bulk loads and detailed result files.
