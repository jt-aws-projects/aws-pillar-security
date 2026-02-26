# Pillar 2: Security

This project provisions security infrastructure aligned with the Security
pillar of the AWS Well-Architected Framework. All resources deploy into
the dedicated Security account (229789308590).

## What This Builds

- KMS customer managed key for CloudTrail log encryption with auto-rotation
- S3 bucket for CloudTrail logs with versioning, KMS encryption, and 365 day retention
- CloudTrail multi-region trail with log file validation and S3 data event logging
- S3 bucket for AWS Config logs with AES-256 encryption
- AWS Config recorder with four managed compliance rules
- Amazon GuardDuty with S3 log analysis and malware protection enabled
- EventBridge rule routing GuardDuty findings of severity 4+ to SNS
- AWS Security Hub with CIS Foundations and AWS Foundational Security standards
- Amazon Macie with 15-minute finding publishing frequency
- IAM account password policy enforcing 16 character minimum with complexity
- SNS topic with email subscription for all security alert delivery

## Architecture

See `docs/architecture-decision-record.md` for design decisions.

## Usage

Copy `terraform.tfvars.example` to `terraform.tfvars` and fill in your values.
```bash
terraform init
terraform plan -var-file="terraform.tfvars" -out=tfplan
terraform apply tfplan
```

## Pillar Alignment

The Security pillar requires identity controls, detective mechanisms, data
protection, and infrastructure hardening. This project demonstrates KMS
encryption, audit logging, threat detection, data classification, compliance
evaluation, and centralized finding aggregation across all five security areas.

## Author

Jhumari Thomas
AWS Certified Solutions Architect
github.com/jt-aws-projects
