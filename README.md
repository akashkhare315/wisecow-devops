# Wisecow on Kubernetes

Wisecow app (from https://github.com/nyrahul/wisecow) with Docker, Kubernetes, GitHub Actions and TLS.

## Run locally
Needs Docker, kind, kubectl, helm and openssl.

    docker build -t wisecow:local .
    kind create cluster
    kind load docker-image wisecow:local
    bash scripts/setup-tls.sh
    kubectl apply -f k8s/
    kubectl rollout status deployment/wisecow
    kubectl -n traefik port-forward svc/traefik 8443:443

In another terminal:

    curl --cacert tls.crt --resolve wisecow.local:8443:127.0.0.1 https://wisecow.local:8443

## CI/CD
On every push to main the workflow builds the image, pushes it to GHCR,
deploys it to a temporary kind cluster and tests HTTPS.

## TLS
Traefik with a self-signed certificate (created by `scripts/setup-tls.sh`).

## Scripts (Problem Statement 2)
    bash scripts/system_health.sh
    python3 scripts/app_health.py <url> [certificate]
