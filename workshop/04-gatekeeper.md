[Workshop home](../WORKSHOP.md)

# Module 4: Governance with Gatekeeper

**Time:** 30 minutes. **Goal:** see admission control stop an unsafe Pod, then
recover through Git. Allow time for Gatekeeper installation and image pulls.

Install Gatekeeper, then install the existing template and constraint. Wait for
the constraint CRD before creating the constraint:

```bash
./scripts/30-install-gatekeeper.sh
kubectl apply -f policies/gatekeepers/constrainttemplate-deny-privileged.yaml
kubectl wait --for=create \
  crd/k8sdenyprivileged.constraints.gatekeeper.sh --timeout=120s
kubectl wait --for=condition=Established \
  crd/k8sdenyprivileged.constraints.gatekeeper.sh --timeout=120s
kubectl apply -f policies/gatekeepers/constraint-deny-privileged.yaml
```

After the constraint has propagated, add the following under the container in
`apps/demo-app/deployment.yaml` (at the same indentation as `image`), commit
that file, and push to your fork:

```yaml
securityContext:
  privileged: true
```

Argo CD will reconcile the Deployment, but the constraint matches **Pods**,
not Deployment objects. Kubernetes may accept the Deployment while
Gatekeeper rejects its new Pods; the app can become unhealthy or remain in a
failed rollout rather than showing an immediate sync rejection. Check:

```bash
kubectl -n demo describe deployment demo-app
kubectl -n demo describe replicasets -l app=demo-app
kubectl -n demo get events --sort-by=.lastTimestamp
```

If the rejection is not visible yet, allow the admission policy time to
propagate and inspect Gatekeeper and ReplicaSet events. Remove the privileged
setting, commit and push the fix, and verify the Deployments recover before
continuing. The provided policy is a basic example covering ordinary
containers in Pods; it is not a complete production security policy.

**Discuss:** Why can the Deployment be accepted even though its Pods are
rejected? Which action corrected the desired state? A policy is an admission
guardrail, not a replacement for code review or image security.

[Next module](05-observability.md) | [Workshop home](../WORKSHOP.md)
