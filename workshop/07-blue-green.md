[Workshop home](../WORKSHOP.md)

# Module 7: Blue/green deployments (advanced)

Argo Rollouts is a separate controller and uses
`apiVersion: argoproj.io/v1alpha1`, `kind: Rollout`. A complete blue/green
setup also needs an active Service, a preview Service, valid selectors, and
the Rollouts controller. The base workload is a standard Deployment.
The optional `kubectl argo rollouts` plugin is needed for its dashboard and
promotion commands. See the [Argo Rollouts blue/green documentation](https://argo-rollouts.readthedocs.io/en/stable/features/bluegreen/).

Implement this in a separate application and namespace so it does not conflict
with Modules 1-5. After configuring manual promotion, deploy a new version,
inspect the preview, and promote only after verification. Blue/green alone does
not guarantee zero downtime or detect application bugs.

[Next module](08-sealed-secrets.md) | [Workshop home](../WORKSHOP.md)
