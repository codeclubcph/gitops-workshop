[Workshop home](../WORKSHOP.md)

# Module 5: Health and observability

**Time:** 15 minutes. **Goal:** distinguish successful synchronization of a
manifest from a healthy application.

The optional `argocd/notifications-config.yaml` defines a notification
template and trigger for degraded health. Install it with:

```bash
kubectl apply -f argocd/notifications-config.yaml
```

This alone does not send notifications: configure a delivery service and
subscribe the Application to the `workshop-health-degraded` trigger using the
[Argo CD Notifications documentation](https://argo-cd.readthedocs.io/en/stable/operator-manual/notifications/).
Keep tokens out of Git. The command modifies the shared Argo CD notifications
ConfigMap, so use it only in the disposable lab.

To observe health without configuring notifications, change the image in
`apps/demo-app/deployment.yaml` to a nonexistent tag such as
`gcr.io/google-samples/hello-app:does-not-exist`, commit, and push. Watch the
Application in Argo CD and inspect:

```bash
kubectl -n demo get pods
kubectl -n demo describe deployment demo-app
kubectl -n demo get events --sort-by=.lastTimestamp
```

New Pods should fail to pull the image and the Deployment will not complete.
Argo CD health may remain `Progressing` before becoming `Degraded`, depending
on the rollout and health checks. Restore the original image, commit and push,
then verify the rollout completes.

**Checkpoint:** Find an `ImagePullBackOff` or image-pull error in the new Pod's
status/events. Explain why valid Kubernetes YAML can still describe an
application that cannot run. Depending on timing, the older Pods may continue
serving while the replacement Pods fail.

[Next module](06-app-of-apps.md) | [Workshop home](../WORKSHOP.md)
