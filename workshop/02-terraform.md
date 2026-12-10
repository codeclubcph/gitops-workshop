[Workshop home](../WORKSHOP.md)

# Module 2: Infrastructure as code

**Time:** 20 minutes. **Goal:** review a plan and provision a foundation
separately from application delivery.

Terraform will create `demo-dev` and `demo-prod` namespaces and a ConfigMap in
each. Do this before Module 3, while those namespaces do not yet exist.
If they already exist, use a fresh lab cluster or explicitly import them rather
than blindly applying.

To avoid using any existing local state, copy only the configuration to a new
temporary directory:

```bash
export TF_LAB_DIR="$(mktemp -d)"
cp infra/terraform/*.tf "$TF_LAB_DIR/"
cd "$TF_LAB_DIR"
terraform init
terraform plan
```

Review the plan: it should create only the two namespaces and two ConfigMaps.
Confirm `kubectl config current-context` still points to your lab, then run
`terraform apply` and approve the plan. Return to the repository with `cd -`.
Keep this terminal and `TF_LAB_DIR` for cleanup; the Terraform state lives
there, not in Git. Never commit state files: they can contain sensitive data.

Terraform manages the namespaces and ConfigMaps; Argo CD manages the
applications. Use clear ownership boundaries so two controllers do not fight
over the same resource.

**Verify and discuss:**

```bash
kubectl get namespaces demo-dev demo-prod
kubectl -n demo-dev get configmap env-config -o yaml
```

Find the `ENVIRONMENT` and `OWNER` values. What would happen if another tool
also tried to manage the same ConfigMap? State is Terraform's record of
ownership, not a substitute for checking the live cluster. Keep `TF_LAB_DIR`
available for the cleanup at the end.

[Next module](03-overlays.md) | [Workshop home](../WORKSHOP.md)
