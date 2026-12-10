# gitops-workshop
# GitOps Without Vendor Lock-In (ArgoCD + Terraform + OPA)

Follow the [complete workshop guide](WORKSHOP.md) after installing the
prerequisites. It includes a four-hour agenda with presentation notes, breaks,
hands-on exercises, troubleshooting, and cleanup, plus advanced follow-up
exercises.
Facilitators can use the separate [facilitator guide](workshop/facilitator.md).

## Prerequisites

The workshop uses Docker, kubectl, kind, Helm, Git, and Terraform (Terraform is
used in the bonus section). Install them with the script for your operating
system:

### macOS

Run in Terminal:

```bash
./scripts/install-prereqs.sh
```

The script installs Homebrew if needed, then installs the tools and Docker
Desktop. Open Docker Desktop and wait for it to start before continuing.

### Ubuntu or Debian Linux

Run in a terminal as your regular user with `sudo` access:

```bash
./scripts/install-prereqs.sh
```

The script configures the official package repositories and installs Docker
Engine and the workshop tools. It adds your user to the `docker` group so kind
can use Docker; membership in this group grants root-equivalent access. Log out
and back in after installation before continuing. Other Linux distributions
are not currently supported by this installer.

### Windows

Run PowerShell as Administrator from the repository folder:

```powershell
.\scripts\install-prereqs.ps1
```

The script installs the tools through winget. If winget is unavailable, install
or update **App Installer** from the Microsoft Store first. Start Docker
Desktop after installation. Use **Git Bash** to run the workshop's `.sh`
scripts.

### Verify the installation

After Docker is running (and, on Linux, after logging back in), verify the
core workshop prerequisites:

```bash
./scripts/00-prereqs-check.sh
```

The checker reports Terraform as an optional bonus tool if it is missing.
