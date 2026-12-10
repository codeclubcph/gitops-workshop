[Workshop home](../WORKSHOP.md)

# Module 8: Sealed Secrets (advanced)

Kubernetes Secret values are base64 encoded, not encrypted by that encoding.
Sealed Secrets uses a controller and the `kubeseal` CLI to encrypt a Secret for
a particular cluster. Follow the [Sealed Secrets installation guide](https://github.com/bitnami-labs/sealed-secrets)
for compatible controller and CLI versions, key backup, and the correct
namespace and name scope.

Generate and seal a **test** secret without committing plaintext. Commit only
the resulting SealedSecret in a Kustomize directory managed by an Application,
then verify the generated Secret exists without printing its contents. A
sealed secret cannot automatically be decrypted by a newly created cluster
unless the appropriate controller keys are restored. Do not use real credentials
for this exercise.

[Next module](09-canary.md) | [Workshop home](../WORKSHOP.md)
