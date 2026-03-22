# Cloud Misconfiguration Demo Repo

This repository is used for demonstrating agent-driven cloud misconfiguration analysis and Terraform remediation.

## Intentional Misconfiguration
The initial state includes a security group that allows SSH from 0.0.0.0/0.

## Demo Flow
1. CSPM finding is detected.
2. Agent enriches context and evaluates risk.
3. Agent generates a Terraform remediation.
4. A pull request is created for review.
