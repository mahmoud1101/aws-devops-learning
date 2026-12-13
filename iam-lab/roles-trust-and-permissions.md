# IAM Roles: Trust and Permissions

## Two different questions

- Trust policy: who can assume the role?
- Permissions policy: what can the role do?

## My examples

- ec2-trust-policy-example.json trusts the EC2 service through ec2.amazonaws.com.
- sts:AssumeRole is the action used to assume the role.
- read-one-object-policy.json permits downloading one specific object from a fictional S3 bucket.
- The trust policy alone does not grant S3 access.

## EC2 roles

An IAM role can provide temporary credentials to an EC2 application.
An instance profile is the container AWS uses to associate a role with an EC2 instance.
Applications should use the role credentials instead of storing permanent access keys in code.

## Validation and safety

Both examples parsed successfully using PowerShell ConvertFrom-Json.
This checks JSON syntax only, not all AWS policy rules or actual access.
No role or instance profile was created. No policies were attached in AWS.
