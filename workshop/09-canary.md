[Workshop home](../WORKSHOP.md)

# Module 9: Canary releases (advanced)

Flagger progressively shifts traffic and evaluates metrics. It needs a
supported traffic-routing provider, monitoring, a compatible workload and
Service, and a complete Canary specification. Installing Flagger alone does
not set up all of those pieces. Follow the
[Flagger documentation](https://docs.flagger.app/) for a provider-specific lab.
Use a separate application from the Rollouts exercise.

Introduce an error, generate traffic, and observe a failed analysis. Flagger
can roll traffic back to the stable version; it does not automatically revert
the Git commit.

[Next module](10-disaster-recovery.md) | [Workshop home](../WORKSHOP.md)
