# Facilitator guide

[Workshop home](../WORKSHOP.md) | [Four-hour agenda](../WORKSHOP.md#four-hour-agenda)

## Facilitator preparation

- Before participants arrive, verify the tool installers, Docker, GitHub access,
  internet access, and sufficient capacity to run a local cluster. Run through
  the lab on a disposable machine or cluster when possible. Image pulls and
  Helm downloads depend on the network.
- Ask participants to install prerequisites in advance and confirm they can
  push to a personal fork. On Windows, use Git Bash for this guide and ensure
  Docker Desktop is running.
- Have a projected terminal and Argo CD UI ready, plus a helper for setup
  issues if available. Never project credentials, Terraform state, or secrets.
- Agree that everyone uses their **own** disposable cluster. Commands that
  change cluster resources or destroy Terraform resources are not appropriate
  for shared or production environments.
- If setup exceeds its slot, pair affected participants with someone whose lab
  works and let them observe. Use the catch-up slot later rather than extending
  into cleanup.

## Presentation outline (20 minutes)

Use the following as speaker notes; no separate slide deck is required.

1. **The problem (3 min):** Ask how participants currently deploy and recover
   an application. Manual changes can drift, and teams need a reviewable history.
2. **GitOps loop (5 min):** Git holds the declared desired state. Argo CD
   reads the configured repository and path, compares desired and live
   resources, and reconciles differences when automation is enabled. A Git
   commit records intent, but repository access controls and review still
   matter. Explain `Synced` versus `OutOfSync`, and `Healthy` versus
   `Progressing` or `Degraded`: sync and health answer different questions.
3. **Architecture (5 min):** Sketch the flow: participant pushes to a fork;
   Argo CD reads the fork and updates Kubernetes; Terraform creates the
   environment; Gatekeeper checks admission requests. Kind runs the Kubernetes
   cluster locally in Docker. Git is not a container registry.
4. **Exercises (4 min):** Preview self-healing, dev/prod overlays, the rejected
   privileged Pod, and a broken image. Highlight that changing the shared base
   affects all three workshop applications. Restore intentional failures
   before moving on.
5. **Safety and questions (3 min):** Check the Kubernetes context, use fake
   data, never commit Terraform state or credentials, and review destroy plans.
   Explain that automated pruning can delete resources and that the final
   cleanup deletes the lab cluster.

**Opening question:** If someone changes a replica count directly in the
cluster, which value should win? Revisit the answer after Module 1.

## Session recap answer key

(1) A live-only change drifts from Git and can be
reverted by self-healing; a pushed change updates desired state. (2) Yes: a
Deployment with an unavailable image can be synced but unable to become
healthy. (3) Terraform created the dev/prod namespaces; the example Gatekeeper
constraint rejected privileged Pods. (4) The root manages the dev and prod
Application objects; it does not install Terraform resources, Gatekeeper, or
secret-controller keys.

Use the [participant recap questions](../WORKSHOP.md#session-recap) and reserve
time for [cleanup](cleanup.md). The [troubleshooting reference](troubleshooting.md)
is available to participants and facilitators.
