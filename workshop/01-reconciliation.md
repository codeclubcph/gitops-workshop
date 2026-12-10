[Workshop home](../WORKSHOP.md)

# Module 1: Continuous reconciliation

**Time:** 30 minutes. **Goal:** distinguish a live-only change from a
Git-backed change. Spend about 10 minutes deploying, 10 on self-healing, and
10 on the Git change and discussion.

An Argo CD Application tells the controller which repository path represents
the desired state. Deploy the application object, then wait for the Deployment:

```bash
kubectl apply -f argocd/application.yaml
```

Wait for `demo-app` to appear in the `demo` namespace in the Argo CD UI, then:

```bash
kubectl -n demo rollout status deployment/demo-app --timeout=180s
kubectl -n demo get pods
```

In the UI, inspect the `demo-app` Application. It should eventually be synced
and healthy with two replicas. Argo CD may take time to detect Git changes and
reconcile; it is not guaranteed to react within seconds.

**Self-healing test:** change the live replica count without changing Git:

```bash
kubectl -n demo scale deployment/demo-app --replicas=1
kubectl -n demo get deployment demo-app --watch
```

Argo CD's `selfHeal` setting should restore two replicas. Press Ctrl+C to stop
watching. If it does not, inspect the Application's sync status and events.

**Change the desired state:** In `apps/demo-app/deployment.yaml`, change
`spec.replicas` from `2` to `3`, then commit and push that file. In the Argo CD
UI, refresh `demo-app` if you do not want to wait for the next repository
poll. Once the new revision is synced, verify:

```bash
kubectl -n demo get deployment demo-app
kubectl -n demo get pods
```

The base Application should now have three desired replicas. The dev and
prod overlays have their own replica patches, so they do not inherit this
replica change. Restore the base value to `2`, commit and push again, and wait
for it to reconcile before continuing.

**Discuss:** Why did the manual scale revert while the committed change
persisted? Is an Application necessarily healthy just because it is synced?

**If blocked:** Check `kubectl -n argocd get applications`, the Application's
conditions in the UI, and `kubectl -n demo describe deployment demo-app`.
Confirm the commit reached your fork's `main` branch and that the Application
uses that fork, rather than the upstream repository.

[Next module](02-terraform.md) | [Workshop home](../WORKSHOP.md)
