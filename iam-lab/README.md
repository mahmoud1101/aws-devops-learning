# IAM Policies and Least Privilege Lab

## What I learned

- IAM policies define permissions through Effect, Action, and Resource.
- Least privilege means granting only the actions and resources needed.
- A wildcard (*) broadens the scope of a permission.
- AmazonS3ReadOnlyAccess is broader than access to one specific object.
- Read-only access is not automatically least privilege.
- IAM roles can provide temporary credentials instead of permanent access keys.

## My example

read-one-object-policy.json allows s3:GetObject for practice.txt in a fictional bucket.
This statement does not grant upload, delete, or bucket-list permissions.
Other policies and restrictions can affect an identity overall access.

## Validation

PowerShell ConvertFrom-Json parsed the file successfully.
I inspected Effect, Action, and Resource.
This checks JSON syntax only, not all AWS policy rules or actual access.

## Safety

The example was saved locally and was not created or attached in AWS.
No users, roles, or access keys were created.
No existing AWS permissions were changed.
