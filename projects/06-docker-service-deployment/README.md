# Docker Service Deployment

Runs a diagnostic HTTP container on loopback only, with read-only filesystem and reduced Linux capabilities.

Start: docker compose up -d
Test: curl http://127.0.0.1:8080
Stop: docker compose down

Requires Docker Compose v2. The service is not exposed to the LAN. Review image provenance and updates before production use.