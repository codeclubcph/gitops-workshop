[Workshop home](../WORKSHOP.md)

# Module 0: Set up the lab

**Time:** 30 minutes. **Goal:** connect your fork, local Kubernetes cluster,
and Argo CD. Work in pairs if someone is still installing prerequisites.

## Fork and configure the repository

1. Fork [the workshop repository](https://github.com/codeclubcph/gitops-workshop)
   on GitHub and clone your fork:

   ```bash
   git clone https://github.com/<your-username>/gitops-workshop.git
   cd gitops-workshop
   ```

   Replace `<your-username>` with your GitHub username in commands and files.
2. Install the prerequisites following the [README](../README.md). Start Docker,
   then run:

   ```bash
   ./scripts/00-prereqs-check.sh
   docker info
   ```

   Windows users should use Git Bash for the commands in this guide.
3. In `argocd/application.yaml`, `argocd/application-dev.yaml`,
   `argocd/application-prod.yaml`, and `argocd/root-app.yaml`, replace each
   `repoURL` with `https://github.com/<your-username>/gitops-workshop.git`.
   Your fork must be accessible to Argo CD; a private fork requires separate
   repository credentials.
4. Verify the base and overlays render, then commit and push the changes to
   your fork's `main` branch. Argo CD reads the **remote** repository, not your
   uncommitted local files.

   ```bash
   kubectl kustomize apps/demo-app
   kubectl kustomize apps/overlays/dev
   kubectl kustomize apps/overlays/prod
   git add argocd/application.yaml argocd/application-dev.yaml \
     argocd/application-prod.yaml argocd/root-app.yaml
   git commit -m "Prepare workshop applications"
   git push origin main
   ```

## Create the cluster and install Argo CD

These commands create a cluster named `gitops-workshop` and change your current
kubectl context. Verify the context before every cluster-changing command.
The lab downloads container images and charts and needs internet access.

```bash
./scripts/10-create-kind.sh
kubectl config current-context
./scripts/20-install-argocd.sh
```

The expected context is `kind-gitops-workshop` unless `CLUSTER_NAME` was set
when creating the cluster. The installation script prints the admin password.
Open `https://localhost:30080` and accept the local self-signed certificate if
prompted. The username is `admin`. To retrieve the initial password again:

```bash
kubectl -n argocd get secret argocd-initial-admin-secret \
  -o jsonpath='{.data.password}' | base64 -d; echo
```

**Checkpoint:** You can open the UI, `kubectl config current-context` shows
the expected lab cluster, and your four Application manifests point to your
fork. Ask a neighbor to explain what Argo CD will read from Git.

**If blocked:** Check `docker info`, `kind get clusters`, and
`kubectl -n argocd get pods`. If port 30080 is already in use, resolve that
conflict before creating the cluster. If Argo CD Pods are still pulling images,
allow extra time and inspect `kubectl -n argocd get events --sort-by=.lastTimestamp`.
Do not delete an existing cluster whose ownership you have not verified.

[Next module](01-reconciliation.md) | [Workshop home](../WORKSHOP.md)
