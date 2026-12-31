# hello-devops

Throwaway Go web server sandbox to practice and harden a $0, non-GCP CI/CD pipeline end-to-end:

```text
GitHub → GitHub Actions → GHCR (ghcr.io) → Railway (Free Plan)
```

## 4-Step Lab Plan

1. **GitHub:** Tiny Go `"hello world"` web server (`GET /`, `GET /healthz`, `0.0.0.0:$PORT`), multi-stage `Dockerfile`, `.dockerignore`, and branch protection on `main`.
2. **GitHub Actions:** PR CI (`gofmt`, `go vet`, `go test`, dry-run Docker build) + CD workflow hardened with least-privilege `permissions:`, SHA-pinned actions, Dependabot, and `BretFisher/gasa`.
3. **GHCR (`ghcr.io`):** Push immutable `:sha-<commit>` + `:latest` images to `ghcr.io/tohweizhong/hello-devops` (public package).
4. **Railway (Free Plan):** Pull the GHCR image directly (no Railway auto-build), trigger rollouts via `railway redeploy`, smoke-test `/healthz`, and run failure/rollback drills.
