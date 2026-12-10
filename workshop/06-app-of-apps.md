[Workshop home](../WORKSHOP.md)

# Module 6: App-of-apps (advanced)

**Time:** 15 minutes for the guided introduction. **Goal:** recognize what
the root Application owns and what it does not.

The app-of-apps pattern uses a parent Application to manage child Application
objects. `argocd/root-app.yaml` includes only the dev and prod Application
files, excluding itself and the notifications ConfigMap. After pushing the fork
URLs from Module 0, apply it:

```bash
kubectl apply -f argocd/root-app.yaml
kubectl -n argocd get applications
```

The parent should manage the two child Applications. It does not install
Gatekeeper, its policies, or sealed secrets: those require additional child
Applications and manifests.

Avoid managing the same Applications both manually and through the parent.
With automated pruning enabled, removing a child manifest can delete the child
Application; deletion of its workloads depends on its finalizers. Do not use
`kubectl delete app --all` in a shared cluster.

**Explore:** In the UI, select `root-bootstrap` and identify the dev and prod
child Applications. Compare their `spec.source.path` values. Discuss what
happens if a child manifest is removed from the root's included files, and
why a Git review matters when pruning is enabled.
