[Workshop home](../WORKSHOP.md)

# Clean up

First restore any intentionally broken Git changes and confirm your kubectl
context. Destroy Terraform-managed resources **before** deleting the cluster,
using the same working directories and state used to create them. For Module 2:

```bash
kubectl config current-context
cd "$TF_LAB_DIR"
terraform plan -destroy
terraform destroy
cd -
```

If you completed the bonus, similarly destroy from its separate working
directory. Review each plan before approval. Finally, from the repository root:

```bash
./scripts/99-cleanup.sh
```

The cleanup script deletes the kind cluster named by `CLUSTER_NAME` (default
`gitops-workshop`); verify that name before running it. It does not delete your
fork, local Terraform working directories, or Docker images.
