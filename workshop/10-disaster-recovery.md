[Workshop home](../WORKSHOP.md)

# Module 10: Disaster recovery (advanced)

Once Module 6 is configured, practice restoring to a **new disposable lab
cluster**. Before deleting the original cluster, destroy its Terraform-managed
resources with their original state as described in [Clean up](cleanup.md).
Then recreate the cluster and Argo CD, configure any repository access, and
reapply the Terraform configuration from Module 2 using its existing state
before applying the root Application. If you skip Terraform, the child
Applications can create the namespaces, but the Terraform ConfigMaps will not
be restored, and Terraform must import those namespaces before taking ownership.
The root restores only resources represented by its
children. Terraform infrastructure, Gatekeeper and its policies, and Sealed
Secrets controller keys are not automatically restored by the current root.
Plan their installation and restore order separately.
