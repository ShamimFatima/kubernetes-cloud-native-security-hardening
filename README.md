# Kubernetes and Cloud-Native Security Associate II

Hands-on Kubernetes security hardening project using kind.

## Implementations
- Kubernetes RBAC least privilege
- Pod Security Admission
- Hardened container images
- NetworkPolicies
- SBOM generation with Syft
- Vulnerability scanning with Trivy and Grype
- Image signing and verification with Cosign
- Gatekeeper and Kyverno admission policies
- Kubernetes control-plane hardening
- CIS kube-bench and Kubescape NSA assessments

## Audit Improvements
- kube-bench failures: 13 to 5
- Kubescape NSA compliance: 50.86% to 74.15%

## Runtime Security Limitation
Falco rules loaded, but syscall event-source initialization failed in the VM. Runtime alerts were not verified. See reports/falco-limitation.md.

## Evidence
See the reports directory for before-and-after audit results and the final evidence report.
