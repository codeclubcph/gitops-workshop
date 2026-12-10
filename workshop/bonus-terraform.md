[Workshop home](../WORKSHOP.md)

# Optional bonus: Terraform resource quota

The checked-in `bonus-terraform/main.tf` provisions a `gitops-prod` namespace
and a quota limiting the **sum of container memory limits** to 1 GiB. Copy the
configuration to a separate fresh Terraform working directory and keep it for
cleanup:

```bash
export TF_BONUS_DIR="$(mktemp -d)"
cp bonus-terraform/*.tf "$TF_BONUS_DIR/"
cd "$TF_BONUS_DIR"
```

Run `terraform init`, review `terraform plan`, and apply only after confirming
the current kubeconfig context and intended resources. Check with
`kubectl -n gitops-prod describe resourcequota memory-limits`. Each container
subject to this quota must specify a memory limit. Use `cd -` to return to the
repository after applying.

To bridge Argo CD and Terraform, point a **separate** Application at this
namespace with `CreateNamespace=false` and a workload whose Kustomize
namespace is also `gitops-prod`. Do not reuse the existing `demo-app`
Application without accounting for its explicit `namespace: demo` in the
base Kustomization. A Pod whose limit would exceed the remaining quota is
rejected; the Deployment object itself may still be accepted. Infrastructure
and controller setup still need adaptation when moving to another cluster or
cloud.

Keep the bonus directory and its state until you have run `terraform destroy`
and reviewed its plan. Do not commit the state.
