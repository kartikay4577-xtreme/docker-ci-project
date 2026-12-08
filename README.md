# Docker CI Pipeline with GitHub Actions

A hands-on DevOps project demonstrating automated Python testing, Docker image building, container validation, vulnerability scanning, and conditional image publishing using GitHub Actions.

## Overview

This project implements an automated Docker CI pipeline that validates application code before building and publishing a container image.

Whenever code is pushed to `main` or a pull request targets `main`, GitHub Actions runs tests, builds the Docker image, performs a container smoke test, and scans the image for vulnerabilities using Trivy.

Images are published to GitHub Container Registry (GHCR) only after the CI job succeeds on a push to `main`.

## Technology Stack

| Category | Technologies |
|---|---|
| Language | Python 3.12 |
| Testing | Pytest |
| Containerization | Docker |
| CI/CD | GitHub Actions |
| Security Scanning | Trivy |
| Container Registry | GitHub Container Registry (GHCR) |
| Version Control | Git, GitHub |

## CI Pipeline Workflow

1. **Checkout:** Retrieves the repository source code.
2. **Environment Setup:** Configures Python and installs dependencies.
3. **Automated Testing:** Executes unit tests using Pytest.
4. **Docker Build:** Builds the container image using Docker Buildx.
5. **Smoke Testing:** Runs the container and validates its expected output.
6. **Security Scanning:** Scans the image with Trivy for HIGH and CRITICAL vulnerabilities.
7. **Security Reporting:** Uploads a JSON vulnerability report as a GitHub Actions artifact.
8. **Image Publishing:** Builds and publishes the image to GHCR after successful CI, only on pushes to `main`.

The Trivy policy fails the pipeline for HIGH or CRITICAL vulnerabilities with available fixes. Unfixed findings are excluded from this enforcement gate and remain visible in the full report.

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

The project uses Trivy to scan the Docker image.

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

## Key DevOps Concepts Demonstrated

- Automated CI pipeline implementation
- Docker image creation and container execution
- Automated unit and smoke testing
- Container vulnerability assessment
- CI failure gates based on security findings
- GitHub Actions artifacts
- Conditional container image publishing
- Least-privilege workflow permissions

## Future Improvements

- Deploy the published image to an AWS environment.
- Add image signing and SBOM generation.
- Improve image reproducibility and dependency pinning.
- Add automated deployment and rollback capabilities.

## Repository

[GitHub Repository](https://github.com/kartikay4577-xtreme/docker-ci-project)


