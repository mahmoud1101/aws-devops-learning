# EC2-to-S3 Least-Privilege Lab

## Goal

Allow an EC2 application to download one private S3 object using an IAM role, without storing permanent access keys.

## Setup

- Amazon Linux EC2 lab server.
- Role: mahmoud-ec2-s3-lab-role.
- Trust policy: EC2 service can assume the role.
- Inline policy: ReadOnlyPracticeObject.
- Permission: s3:GetObject for practice.txt in mahmoud1101-ec2-s3-lab-20261213.

## Verified results

- AWS STS identified the expected assumed role.
- Downloading practice.txt succeeded.
- The downloaded file SHA-256 hash matched the original.
- Listing objects failed with AccessDenied because s3:ListBucket was not granted.

## What this demonstrates

The required download worked while the unneeded listing action was denied.
These tests do not prove that every possible AWS action is restricted.

## Cleanup

S3 and IAM cleanup complete: confirmed all three EC2 instances were stopped, detached the lab role, deleted the practice object and empty bucket, and deleted the dedicated lab role. EC2 instances and attached storage were retained; storage can still incur usage.
Keep the project notes and policy examples in GitHub.

