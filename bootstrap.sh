#!/usr/bin/env bash
set -euo pipefail

# folders
mkdir -p apps/web/src/{routes,components,lib} \
         packages/{schemas,content-templates,token-kits} \
         server/{functions,pocketbase} \
         .github/{workflows,ISSUE_TEMPLATE}

# .gitignore
cat <<'EOF' > .gitignore
node_modules/
dist/
.build/
.env*
.DS_Store
pnpm-lock.yaml
npm-debug.log*
yarn.lock
EOF

# LICENSE (MIT)
cat <<'EOF' > LICENSE
MIT License

Copyright (c) 2025 Your Name

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to do so, subject to the
following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.
EOF

# README
cat <<'EOF' > README.md
# Mememachine (OSS)

Open-Source toolkit to find meme narratives, plan coins, build sites, create tokens (testnets), and generate content — free-tier / local-first.

## Packages & Apps
- apps/web — Frontend (SvelteKit/Next)
- packages/schemas — Shared TS/Zod types
- server/functions — RSS ingest (serverless or GH Actions)
- packages/content-templates — SVG/raid text templates

## Dev Quickstart
- Clone repo
- Install deps later (when app is added)
- CI runs via GitHub Actions

## License
MIT
EOF

# CONTRIBUTING
cat <<'EOF' > CONTRIBUTING.md
# Contributing

1. Fork + branch from `main`.
2. Commit with `-s` (DCO Sign-off). Example:
   git commit -s -m "feat: add narrative card"
3. Open a PR. CI must pass.

## Dev hints
- Keep code small and modular.
- Add/Update tests if needed.
EOF

# CODE OF CONDUCT
cat <<'EOF' > CODE_OF_CONDUCT.md
# Code of Conduct
This project follows the Contributor Covenant. Be respectful, inclusive, and constructive.
Report issues to the maintainers via GitHub Issues.
EOF

# SECURITY
cat <<'EOF' > SECURITY.md
# Security Policy
If you discover a vulnerability, please open a private security advisory on GitHub or email the maintainers.
EOF

# DCO
cat <<'EOF' > DCO
Developer Certificate of Origin
Version 1.1

By making a contribution, you certify that:
(1) The contribution was created by you or you have the right to submit it.
(2) You license the contribution under the project's license.
(3) You are authorized to submit it.

Sign your commits with: git commit -s
EOF

# PR Template
cat <<'EOF' > .github/pull_request_template.md
## Summary
- What does this PR change?

## Checklist
- [ ] I used `git commit -s` (DCO sign-off)
- [ ] CI passes
EOF

# Issue Templates
cat <<'EOF' > .github/ISSUE_TEMPLATE/bug_report.md
---
name: Bug report
about: Create a report to help us improve
---

**Describe the bug**
**To Reproduce**
**Expected behavior**
**Screenshots**
**Environment**
EOF

cat <<'EOF' > .github/ISSUE_TEMPLATE/feature_request.md
---
name: Feature request
about: Suggest an idea
---

**Problem**
**Proposed solution**
**Alternatives**
**Additional context**
EOF

# CI workflow
cat <<'EOF' > .github/workflows/ci.yml
name: CI

on:
  push:
    branches: [ "main" ]
  pull_request:
    branches: [ "main" ]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-node@v4
        with:
          node-version: '20'
          cache: 'npm'
      - run: npm -v
      - run: echo "No build yet — skeleton repo."
  lint:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: echo "No linter yet — add later."
EOF

echo "✅ Bootstrap completed."

