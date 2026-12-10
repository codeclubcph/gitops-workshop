[Workshop home](../WORKSHOP.md)

# Troubleshooting reference

Run these commands only against the lab context. If a resource does not exist
yet, wait for the corresponding controller to create it and check the preceding
step.

| Symptom | Check | Next step |
| --- | --- | --- |
| Cluster creation fails | `docker info` and `kind get clusters` | Start Docker, inspect the error, and verify cluster name and port conflicts. |
| Argo CD is not ready | `kubectl -n argocd get pods` and `kubectl -n argocd get events --sort-by=.lastTimestamp` | Check image pulls and readiness; allow time for downloads. |
| Application stays out of sync | `kubectl -n argocd describe application demo-app` | Check repository access, branch, path, sync errors, and whether the commit was pushed. |
| Deployment or Pods are missing | `kubectl -n demo get deployments,replicasets,pods` | Inspect Application conditions and namespace events. |
| Pods cannot start | `kubectl -n demo describe pods -l app=demo-app` | Look for image-pull failures or admission rejections; fix the Git change and push. |
| Gatekeeper test does not reject Pods | `kubectl get k8sdenyprivileged` and `kubectl -n gatekeeper-system get pods` | Confirm controller readiness, constraint creation, and policy propagation; inspect ReplicaSet events. |
| Terraform reports an existing namespace | `kubectl get namespaces demo-dev demo-prod` | Stop and check ownership; use a fresh lab or intentionally import rather than overwriting state. |

If GitOps seems slow, first verify the remote commit and Application revision;
a local, unpushed edit is invisible to Argo CD. Refresh the Application in the
UI to request a repository refresh. If a participant is blocked for several
minutes, have them pair up and return to the issue during the catch-up slot.
