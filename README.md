# Docker CI Pipeline with GitHub Actions

A hands-on DevOps project demonstrating automated Python testing, Docker image building, container validation, vulnerability scanning, and multi-platform image publishing using GitHub Actions.

## Overview

This project implements an automated Docker CI pipeline that validates application code before building and publishing a container image.

Whenever code is pushed to `main` or a pull request targets `main`, GitHub Actions runs tests, builds the Docker image, performs a container smoke test, and scans the image for vulnerabilities using Trivy.

After successful CI validation, images are published to GitHub Container Registry (GHCR) on pushes to `main`.

The publishing workflow supports both `linux/amd64` and `linux/arm64` architectures.

## Technology Stack

| Category | Technologies |
|---|---|
| Language | Python 3.12 |
| Testing | Pytest |
| Containerization | Docker |
| CI/CD | GitHub Actions |
| Build System | Docker Buildx |
| Multi-platform Support | QEMU |
| Security Scanning | Trivy |
| Container Registry | GitHub Container Registry (GHCR) |
| Version Control | Git, GitHub |

## CI Pipeline Workflow

1. **Checkout:** Retrieves the repository source code.
2. **Environment Setup:** Configures Python and installs dependencies.
3. **Automated Testing:** Executes unit tests using Pytest.
4. **Docker Build:** Builds the container image using Docker Buildx.
5. **Smoke Testing:** Runs the container and validates its expected output.
6. **Security Scanning:** Scans the validation image with Trivy for HIGH and CRITICAL vulnerabilities.
7. **Security Reporting:** Uploads a JSON vulnerability report as a GitHub Actions artifact.
8. **Image Publishing:** Builds and publishes the Docker image to GHCR after successful CI, only on pushes to `main`.
9. **Multi-platform Builds:** Publishes images for both `linux/amd64` and `linux/arm64` using Docker Buildx and QEMU.

The Trivy policy fails the pipeline for HIGH or CRITICAL vulnerabilities with available fixes. Unfixed findings are excluded from this enforcement gate and remain visible in the full report.

**Note:** Passing the enforcement gate does not mean the image is vulnerability-free. The multi-platform publishing job separately builds the images; the Trivy scan runs on the validation image in the CI job.

## Project Structure

```text
docker-ci-project/
├── .github/
│   └── workflows/
│       └── docker-ci.yml
├── .dockerignore
├── .gitignore
├── Dockerfile
├── app.py
├── requirements.txt
├── test_app.py
└── README.md
```

## Run Locally

### 1. Clone the repository

```bash
git clone https://github.com/kartikay4577-xtreme/docker-ci-project.git
cd docker-ci-project
```

### 2. Create a virtual environment

```bash
python3 -m venv venv
source venv/bin/activate
```

### 3. Install dependencies

```bash
pip install -r requirements.txt
```

### 4. Run tests

```bash
pytest -v
```

### 5. Build the Docker image

```bash
docker build -t python-docker-ci:local .
```

### 6. Run the container

```bash
docker run --rm python-docker-ci:local
```

Expected output:

```text
Container application result: 42
```

## Security Scanning

The project uses Trivy to scan Docker images for HIGH and CRITICAL vulnerabilities.

Run a vulnerability scan:

```bash
trivy image --severity HIGH,CRITICAL python-docker-ci:local
```

The CI enforcement policy is:

```bash
trivy image \
  --severity HIGH,CRITICAL \
  --ignore-unfixed \
  --exit-code 1 \
  python-docker-ci:local
```

This policy fails the CI job when HIGH or CRITICAL vulnerabilities with available fixes are detected.

Unfixed vulnerabilities are excluded from the enforcement gate but remain visible in the full vulnerability report uploaded as a GitHub Actions artifact.

## Multi-platform Docker Image

The project publishes Docker images for both AMD64 and ARM64 architectures using Docker Buildx and QEMU.

**Published GHCR image:**

`ghcr.io/kartikay4577-xtreme/docker-ci-project:latest`

### Pull the published image

```bash
docker pull ghcr.io/kartikay4577-xtreme/docker-ci-project:latest
```

### Inspect image architecture

```bash
docker image inspect ghcr.io/kartikay4577-xtreme/docker-ci-project:latest \
  --format '{{.Os}}/{{.Architecture}}'
```

### Run the published container

```bash
docker run --rm ghcr.io/kartikay4577-xtreme/docker-ci-project:latest
```

Expected output:

```text
Container application result: 42
```

The published image has been verified on an ARM64 Apple Silicon machine. AMD64 execution was also verified using platform emulation.

## Key DevOps Concepts Demonstrated

- Automated CI pipeline implementation
- Docker image creation and container execution
- Docker Buildx and multi-platform image builds
- Automated unit and smoke testing
- Container vulnerability assessment
- CI failure gates based on security findings
- GitHub Actions artifacts
- Conditional container image publishing
- GitHub Container Registry integration
- Least-privilege workflow permissions

## Future Improvements

- Deploy the published image to an AWS environment.
- Add image signing and SBOM generation.
- Improve image reproducibility and dependency pinning.
- Add automated deployment and rollback capabilities.

## Repository

[GitHub Repository](https://github.com/kartikay4577-xtreme/docker-ci-project)

