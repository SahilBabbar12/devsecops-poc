# DevSecOps POC – Trivy Integration

## Project Overview
This project demonstrates integrating **Trivy** into a Java Maven application build pipeline using **GitHub Actions**.

The objective is to identify vulnerabilities in Java dependencies and Docker images and prevent insecure builds from passing the security gate.

## Technology Stack
- Java 17
- Maven
- Docker
- Trivy
- GitHub Actions
- Git and GitHub

## Project Structure

```text
devsecops-poc/
├── src/
│   └── main/java/
│       └── App.java
├── .github/
│   └── workflows/
│       └── trivy-scan.yml
├── Dockerfile
├── pom.xml
└── README.md
```

## What Has Been Implemented

1. Created a Java Maven application.
2. Added Log4j dependencies for vulnerability testing.
3. Built the application using Maven.
4. Created a Docker image for the Java application.
5. Installed Trivy and performed local Docker image vulnerability scans.
6. Generated JSON vulnerability reports using Trivy.
7. Integrated Trivy into GitHub Actions.
8. Configured a security gate to fail the pipeline when HIGH or CRITICAL vulnerabilities are detected.
9. Configured GitHub Actions to upload the Trivy JSON report as an artifact.

## Local Build and Scan

Build the Java application:

```bash
mvn clean package dependency:copy-dependencies
```

Build the Docker image:

```bash
docker build -t devsecops-poc:v1 .
```

Scan the Docker image:

```bash
sudo trivy image --scanners vuln --severity HIGH,CRITICAL devsecops-poc:v1
```

Generate a JSON report:

```bash
sudo trivy image --scanners vuln --severity HIGH,CRITICAL \
  --format json --output trivy-report.json devsecops-poc:v1
```

## GitHub Actions Pipeline

The workflow is located at:

`.github/workflows/trivy-scan.yml`

The pipeline performs the following steps:

1. Checkout source code.
2. Set up Java 17.
3. Build the Java application.
4. Build the Docker image.
5. Scan the image using Trivy.
6. Generate a JSON vulnerability report.
7. Upload the report as a GitHub Actions artifact.
8. Apply the security gate for HIGH and CRITICAL vulnerabilities.

## Viewing the Trivy Report

1. Open the GitHub repository.
2. Navigate to the **Actions** tab.
3. Open the latest workflow run.
4. Download `trivy-vulnerability-report` from the Artifacts section.
5. Extract the ZIP file and open `trivy-report.json`.

## Expected Security Behaviour

| Scan result | Expected behaviour |
|---|---|
| No matching HIGH/CRITICAL vulnerabilities | Security gate passes |
| HIGH/CRITICAL vulnerabilities detected | Security gate fails |
| Scan error | Pipeline may fail |

## Enhancements

- Integrate Snyk for Java dependency auditing.
- Add dependency vulnerability scanning to the Maven build.
- Generate user-friendly HTML security reports.
- Demonstrate vulnerability remediation.
- Extend the pipeline with deployment-stage security controls.

---
**Status:** Work in Progress  
