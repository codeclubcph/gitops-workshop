# GitOps workshop: zero to hero

Build a local Kubernetes lab and explore how Git, Argo CD, Terraform, and
Gatekeeper fit together. The four-hour session includes a presentation,
hands-on exercises, breaks, and cleanup. Modules 7-10 are follow-up material,
not part of the timed core lab. Use a disposable cluster and a personal fork.

## What you will learn

By the end of the session, you should be able to:

- Explain desired state, reconciliation, drift, and the difference between
  Argo CD's sync status and application health.
- Deploy an application from Git and observe self-healing.
- Explain the ownership boundary between Terraform and Argo CD.
- Compare dev and prod using Kustomize overlays.
- Observe a Gatekeeper admission rejection and recover by changing Git.
- Diagnose an unhealthy rollout and explain what the root Application manages.

**Audience:** people comfortable using a terminal and Git. Kubernetes experience
is useful but not required; the opening presentation introduces the concepts.
Participants need a GitHub account, permission to fork and push, a working
container runtime, internet access, and the tools listed in the [README](README.md).
Terraform is required for Module 2 and the optional bonus. Complete tool
installation before the session: downloads and administrative permissions can
otherwise consume a significant part of the lab.

> Older repository revisions included Terraform state and an installed provider.
> They are removed from the current revision but may still exist in Git history
> or an older local checkout. Do not use state from another environment. Module 2
> uses a separate working directory and fresh state.

## Four-hour agenda

Times are relative to the start and total **240 minutes**, including breaks.
Modules 7-10 can be explored after the session. The last optional exercise is
also catch-up time; do not skip cleanup to finish it.

| Time | Duration | Activity | Outcome |
| --- | ---: | --- | --- |
| 00:00-00:20 | 20 min | [Presentation: GitOps and the lab](workshop/facilitator.md#presentation-outline-20-minutes) | Understand the architecture and safety rules |
| 00:20-00:50 | 30 min | [Module 0: setup](workshop/00-setup.md) | Argo CD UI is reachable |
| 00:50-01:20 | 30 min | [Module 1: reconciliation](workshop/01-reconciliation.md) | Observe reconciliation in both directions |
| 01:20-01:40 | 20 min | [Module 2: Terraform](workshop/02-terraform.md) | Create namespaces and inspect state ownership |
| 01:40-01:50 | 10 min | Break | |
| 01:50-02:15 | 25 min | [Module 3: dev and prod](workshop/03-overlays.md) | Compare one and three replicas |
| 02:15-02:45 | 30 min | [Module 4: Gatekeeper](workshop/04-gatekeeper.md) | Reject a privileged Pod and recover |
| 02:45-03:00 | 15 min | [Module 5: health](workshop/05-observability.md) | Diagnose and fix an image pull failure |
| 03:00-03:15 | 15 min | [Module 6: app-of-apps](workshop/06-app-of-apps.md) | Inspect the parent and its two children |
| 03:15-03:25 | 10 min | Break | |
| 03:25-03:40 | 15 min | Catch up or [optional quota bonus](workshop/bonus-terraform.md) | Close gaps or inspect a resource quota |
| 03:40-04:00 | 20 min | [Recap](#session-recap), questions, and [cleanup](workshop/cleanup.md) | Explain the workflow and destroy lab resources |

Facilitators: see the [facilitator guide](workshop/facilitator.md) for
preparation, presentation notes, and the recap answer key.

## Follow-up modules

Modules 7-10 are optional and outside the four-hour core session.

- [Module 7: Blue/green deployments](workshop/07-blue-green.md)
- [Module 8: Sealed Secrets](workshop/08-sealed-secrets.md)
- [Module 9: Canary releases](workshop/09-canary.md)
- [Module 10: Disaster recovery](workshop/10-disaster-recovery.md)

## Session recap

Before cleanup, consider these questions:

1. What is the difference between changing a live replica count and changing it
   in Git?
2. Can an Application be synced but unhealthy? Give an example from the lab.
3. Which tool owned the namespaces, and what did Gatekeeper reject?
4. What does the root Application restore, and what does it not restore?

Then follow [Clean up](workshop/cleanup.md). If time is short, prioritize the
destroy plan and cluster cleanup over the bonus and extended questions.

See the [troubleshooting reference](workshop/troubleshooting.md) if you get
stuck. All shell commands in the module pages assume you are at the repository
root unless a step says otherwise.
