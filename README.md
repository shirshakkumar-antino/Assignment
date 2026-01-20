# Secure-CRUD Project

This project implements a multi-container CRUD system with a secure architecture, automated deployment, and CI/CD pipeline.

## Project Structure

```plaintext
.
├── src/                # App source code (Spring Boot)
├── nginx/              # Nginx configuration files
├── docker-compose.yml  # Orchestration file
├── Dockerfile          # App container instructions
├── deploy.sh           # Automation script
└── README.md           # Setup instructions & Docker Hub link
```

## Prerequisites

*   Docker
*   Docker Compose

## Setup & Deployment

1.  **Clone the repository.**
2.  **Environment Variables:**
    Copy `.env.example` to `.env` and update the values if necessary (default is `myuser`/`mypassword`).
    ```bash
    cp .env.example .env
    ```
3.  **Run the deployment script:**
    ```bash
    ./deploy.sh
    ```
    This script will:
    *   Check prerequisites.
    *   Clean up any existing containers.
    *   Build and launch the containers.
    *   Perform a health check.

4.  **Access the Application:**
    Once the script prints `[SUCCESS]`, the application is available at: `http://localhost/api/todos`

## CI/CD Pipeline

The project includes a GitHub Actions workflow (`.github/workflows/ci.yml`) that triggers on every push to the `main` branch.

**To enable CI/CD:**

1.  Go to your GitHub repository settings -> Secrets and variables -> Actions.
2.  Add the following repository secrets:
    *   `DOCKER_USERNAME`: Your Docker Hub username.
    *   `DOCKER_PASSWORD`: Your Docker Hub password (or access token).
3.  Update the image name in `.github/workflows/ci.yml` if you want to use a specific repository name (defaults to `secure-crud-app`).

## Architecture

*   **Proxy (Nginx):** Listens on port 80 and forwards traffic to the App.
*   **App (Spring Boot):** Runs on port 8080 (internal), handles business logic.
*   **Database (PostgreSQL):** Stores data, credentials passed via environment variables.

## Docker Hub

[Link to Docker Hub Repository](https://hub.docker.com/) (Please update with your actual link)
