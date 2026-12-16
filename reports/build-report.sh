#!/usr/bin/env bash
set -e
cd ~/k8s-sec-lab

{
  echo "# Kubernetes and Cloud-Native Security - Evidence Report"
  echo
  echo "Date: $(date -u +%F)"
  echo
  echo "## 1. CIS kube-bench audit"
  echo "Before:"
  jq '.Totals' reports/kube-bench-before.json
  echo "After:"
  jq '.Totals' reports/kube-bench-after.json
  echo
  echo "## 2. Kubescape NSA compliance"
  echo "Before: $(jq '.summaryDetails.complianceScore' reports/kubescape-before.json)%"
  echo "After: $(jq '.summaryDetails.complianceScore' reports/kubescape-after.json)%"
  echo
  echo "## 3. Kubernetes nodes"
  kubectl get nodes
  echo
  echo "## 4. Namespace Pod Security labels"
  kubectl get ns shop legacy-tools -o json | jq -r \
    '.items[] | "\(.metadata.name): enforce=\(.metadata.labels["pod-security.kubernetes.io/enforce"])"'
  echo
  echo "## 5. NetworkPolicies"
  kubectl get netpol -A
  echo
  echo "## 6. Kyverno admission policies"
  kubectl get clusterpolicy 2>/dev/null || true
  echo
  echo "## 7. Signed image digest"
  if [ -f supply-chain/approved-digest.txt ]; then
    cat supply-chain/approved-digest.txt
  else
    echo "Digest evidence file not found; see supply-chain SBOM and signing evidence."
  fi
  echo
  echo "## 8. Falco runtime detection"
  cat reports/falco-limitation.md
  echo
  echo "Runtime alerts were not verified because Falco syscall initialization failed in this VM."
} > reports/evidence.md

echo "===== VERIFY REPORT ====="
test -s reports/evidence.md
test -s reports/kube-bench-after.json
test -s reports/kubescape-after.json
cat reports/evidence.md

echo "===== TASK 8 EVIDENCE FILES ====="
ls -lh reports/
cd ~/k8s-sec-lab

cat > reports/evidence.md <<'EOF'
# Kubernetes Cloud-Native Security - Final Evidence

## CIS kube-bench
- Before: 13 failed checks
- After: 5 failed checks
- Improvement: 61.5%

## Kubescape NSA
- Before: 50.85646%
- After: 74.14554%
- Improvement: 23.28908 percentage points
- Critical findings: 0
- Remaining failed controls: 10
- Action required: 5

## Security implementation
- RBAC hardening
- Pod Security Admission
- Hardened containers
- NetworkPolicies
- SBOM generation
- Cosign signing and verification
- Gatekeeper and Kyverno policies
- Control-plane hardening

## Falco limitation
Falco custom rules loaded, but syscall event-source initialization failed in this VM. Runtime alerts were not verified. See falco-limitation.md.

## Scanner limitation
Kubescape reported unavailable cloud-provider information and controls requiring its operator.
