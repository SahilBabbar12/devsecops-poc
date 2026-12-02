# DevSecOps POC – Trivy Integration

## 1. Project Overview

This project demonstrates how to integrate **Trivy vulnerability scanning into a Java application's CI/CD pipeline using GitHub Actions**.

The objective is to identify vulnerabilities in Java dependencies and container images, generate vulnerability reports, and prevent builds from passing when HIGH or CRITICAL vulnerabilities are detected.

## 2. Technologies Used

- Java 17
- Maven
- Docker
- Trivy
- GitHub Actions
- Ubuntu (GitHub-hosted runner)
- jq (JSON report processing)

## 3. Project Structure

```text
devsecops-poc/
├── .github/
│   └── workflows/
│       └── trivy-scan.yml
├── src/
│   └── main/
│       └── java/
│           └── App.java
├── Dockerfile
├── pom.xml
├── .gitignore
└── README.md
```

## 4. Implementation

### Step 1: Build the Java Application

Build the application and copy its dependencies:

```bash
mvn clean package dependency:copy-dependencies
```

### Step 2: Build the Docker Image

```bash
docker build -t devsecops-poc:v1 .
```

### Step 3: Scan the Docker Image Locally

Run a Trivy vulnerability scan:

```bash
sudo trivy image --scanners vuln --severity HIGH,CRITICAL devsecops-poc:v1
```

To enforce a security gate locally:

```bash
sudo trivy image --scanners vuln --severity HIGH,CRITICAL --exit-code 1 devsecops-poc:v1
```

Trivy returns a non-zero exit code when the scan finds vulnerabilities matching the configured severity levels.

### Step 4: Demonstrate Vulnerability Detection and Remediation

The POC uses Apache Log4j to demonstrate vulnerability detection.

**Vulnerable version:**
- Log4j 2.14.1
- Trivy detects known HIGH and CRITICAL vulnerabilities, including Log4Shell-related CVEs.

**Patched version:**
- Log4j 2.26.1
- Rebuild and rescan the Docker image to verify the remediation.

The objective is to demonstrate how dependency updates can reduce known security risks.

## 5. GitHub Actions Integration

The GitHub Actions workflow is located at:

```text
.github/workflows/trivy-scan.yml
```

The workflow runs on:
- Push to the `main` branch
- Pull requests targeting `main`
- Manual execution using `workflow_dispatch`

### Pipeline activities

1. Checkout source code.
2. Set up Java 17.
3. Build the Java application using Maven.
4. Build the Docker image.
5. Scan the image using Trivy.
6. Generate a full JSON vulnerability report.
7. Create a simplified JSON report containing vulnerability details.
8. Upload both reports as GitHub Actions artifacts.
9. Execute the Trivy security gate.

### Security Gate

The pipeline is configured to fail when HIGH or CRITICAL vulnerabilities are detected.

This helps prevent vulnerable builds from passing the configured CI security check.

## 6. Trivy Vulnerability Reports

The workflow generates two reports:

| Report | Purpose |
|---|---|
| `trivy-report.json` | Full Trivy scan output, including metadata |
| `trivy-vulnerabilities.json` | Simplified vulnerability details |

The simplified report includes:

- Target
- Package name
- Installed version
- Fixed version
- Vulnerability ID
- Severity
- Title
- Description

### Downloading Reports

1. Open the GitHub repository.
2. Select the **Actions** tab.
3. Open the relevant workflow execution.
4. Find the **Artifacts** section.
5. Download `trivy-vulnerability-reports`.

The downloaded archive contains both JSON reports.

## 7. Expected Results

| Scenario | Expected result |
|---|---|
| Log4j 2.14.1 with detected HIGH/CRITICAL vulnerabilities | Security gate fails |
| Log4j 2.26.1 with no matching HIGH/CRITICAL findings | Security gate passes |

A successful scan means no vulnerabilities matching the configured severity and scanner settings were reported. It does not guarantee that the application is completely vulnerability-free.

## 8. Outcome

This POC demonstrates:

- Container image vulnerability scanning using Trivy.
- Detection of vulnerable Java dependencies within a container image.
- Vulnerability remediation through dependency upgrades.
- Automated security scanning using GitHub Actions.
- Security gate enforcement based on vulnerability severity.
- Generation and publication of full and simplified JSON reports.