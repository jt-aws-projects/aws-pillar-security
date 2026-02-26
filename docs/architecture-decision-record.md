# Architecture Decision Record: Security

## Decision 1: Dedicated Security Account
All security tooling deploys into an isolated Security account. This means
an attacker who compromises Dev or Prod cannot disable GuardDuty, delete
CloudTrail logs, or modify Config rules. The security account is the one
account where no day-to-day workloads run.

## Decision 2: Customer Managed KMS Key for CloudTrail
AWS-managed encryption trusts AWS to control the key. A customer managed
key means you control who can encrypt and decrypt. The key policy explicitly
grants only CloudTrail the ability to encrypt and only the account root the
ability to manage. Key rotation is enabled so the encryption material
rotates automatically every year without any manual action.

## Decision 3: Multi-Region CloudTrail with Log File Validation
A single-region trail misses API calls made in other regions. Multi-region
means every API call across every region is captured. Log file validation
generates a hash for every log file so you can prove the logs have not been
tampered with after delivery.

## Decision 4: GuardDuty Severity Threshold of 4
GuardDuty severity runs from 1 to 10. Findings below 4 are informational.
Routing every finding to email would create noise and cause alert fatigue.
The EventBridge rule filters to severity 4 and above, which covers medium,
high, and critical findings only.

## Decision 5: Security Hub with Two Standards
CIS AWS Foundations Benchmark covers baseline hardening controls.
AWS Foundational Security Best Practices covers service-specific controls.
Running both gives a comprehensive compliance score and surfaces the most
common misconfigurations across IAM, S3, CloudTrail, GuardDuty, and more.

## Decision 6: IAM Password Policy
The management console still allows human login. Enforcing a 16 character
minimum with complexity requirements and 24-password reuse prevention reduces
the risk of credential-based attacks. The 90 day rotation forces regular
credential hygiene without being so aggressive it causes lockouts.
