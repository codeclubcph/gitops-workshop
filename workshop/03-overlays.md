[Workshop home](../WORKSHOP.md)

# Module 3: Dev and prod overlays

**Time:** 25 minutes. **Goal:** explain how one base produces different
desired states without copying the entire workload.

Kustomize combines a shared base with environment-specific replica counts:
one for dev and three for prod. Apply the existing Application manifests:

```bash
kubectl apply -f argocd/application-dev.yaml
kubectl apply -f argocd/application-prod.yaml
```

Wait for both Deployments to appear in the Argo CD UI, then run:

```bash
kubectl -n demo-dev rollout status deployment/demo-app --timeout=180s
kubectl -n demo-prod rollout status deployment/demo-app --timeout=180s
kubectl get deployments -n demo-dev
kubectl get deployments -n demo-prod
```

Confirm each Application is synced and that the replica counts differ. The
Applications include `CreateNamespace=true`; namespaces already created by
Terraform are reused. Do not separately declare the same namespace as an
Argo-managed resource.

**Explore:** Open `apps/overlays/dev/replicas.yaml` and the corresponding prod
file. Render each overlay with `kubectl kustomize` and compare the Deployment
replica counts and namespaces. Then view both Applications in Argo CD.

**Optional challenge:** Change the dev patch from `1` to `2`, commit and push,
and observe dev without changing prod. Restore the patch to `1`, commit and
push again, and confirm dev returns to one replica. Avoid editing the shared
base for an environment-only change.

**Checkpoint:** Dev has one desired replica and prod has three. Explain why
changing the base image would still affect both environments.

[Next module](04-gatekeeper.md) | [Workshop home](../WORKSHOP.md)
